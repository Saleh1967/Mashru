#!/usr/bin/env python3
"""Small, auditable reference model for licensed knowledge matrices.

Run `python3 knowledge_matrix_engine.py --demo` for a deterministic scenario.
This is a transparent rule-and-evidence prototype, not a trained predictor.
"""

from __future__ import annotations

import argparse
import json
from dataclasses import asdict, dataclass, field
from typing import Dict, Iterable, List, Optional, Sequence, Set, Tuple


STATUSES = {
    "proposed", "licensed", "selected", "prohibited", "deferred",
    "missing", "not_applicable", "abstained",
}


@dataclass
class Evidence:
    evidence_id: str
    claim_id: str
    description: str
    source: str
    observed_at: str
    location: str
    active: bool = True
    status: str = "licensed"


@dataclass
class Concept:
    concept_id: str
    label: str
    parents: List[str]
    definition: str
    differentiators: List[str]
    evidence_ids: List[str]
    prerequisites: List[str] = field(default_factory=list)
    priority: float = 1.0
    root: bool = False
    inheritance_rules: List[str] = field(default_factory=list)


@dataclass
class GeneralRule:
    rule_id: str
    antecedents: List[str]
    conditions: List[str]
    blockers: List[str]
    conclusion: str
    evidence_ids: List[str]
    allowed_locations: List[str]
    valid_from: Optional[str] = None
    valid_until: Optional[str] = None
    mode: str = "conditional"  # deterministic_claim | conditional | probabilistic
    status: str = "proposed"


@dataclass
class ProbabilityVector:
    vector_id: str
    context: str
    outcomes: Dict[str, float]
    evidence_ids: List[str]
    location: str
    calibrated: bool = False


@dataclass
class SpecificCase:
    case_id: str
    entities: List[str]
    event: str
    roles: Dict[str, str]
    conditions: List[str]
    observed_at: str
    location: str
    evidence_ids: List[str]


class KnowledgeMatrixEngine:
    """Three linked layers: general rules, probability vectors, case records."""

    def __init__(self) -> None:
        self.evidence: Dict[str, Evidence] = {}
        self.concepts: Dict[str, Concept] = {}
        self.rules: Dict[str, GeneralRule] = {}
        self.vectors: Dict[str, ProbabilityVector] = {}
        self.cases: Dict[str, SpecificCase] = {}
        self.withdrawn: Set[str] = set()

    def add_evidence(self, evidence: Evidence) -> None:
        self.evidence[evidence.evidence_id] = evidence
        if not evidence.active:
            self.withdrawn.add(evidence.evidence_id)

    def withdraw_evidence(self, evidence_id: str) -> None:
        if evidence_id not in self.evidence:
            raise KeyError(f"Unknown evidence: {evidence_id}")
        self.evidence[evidence_id].active = False
        self.evidence[evidence_id].status = "withdrawn"
        self.withdrawn.add(evidence_id)

    def active_evidence(self, refs: Iterable[str]) -> List[str]:
        return [r for r in refs if r in self.evidence and self.evidence[r].active
                and r not in self.withdrawn]

    def add_concept(self, concept: Concept) -> None:
        if concept.root and concept.parents:
            raise ValueError("A declared root cannot also have parents")
        if not concept.root and not concept.parents:
            raise ValueError("An active taxonomic concept needs a parent or declared root")
        unknown_parents = [p for p in concept.parents if p not in self.concepts]
        if unknown_parents:
            raise ValueError(f"Parents must be registered first: {unknown_parents}")
        self.concepts[concept.concept_id] = concept

    def concept_status(self, concept_id: str, seen: Optional[Set[str]] = None) -> Tuple[str, List[str]]:
        """License only with identity, boundary, lineage, inheritance and active witness."""
        if concept_id not in self.concepts:
            return "missing", [f"unknown_concept:{concept_id}"]
        seen = set() if seen is None else seen
        if concept_id in seen:
            return "prohibited", [f"lineage_cycle:{concept_id}"]
        seen.add(concept_id)
        c = self.concepts[concept_id]
        missing: List[str] = []
        if not c.definition.strip():
            missing.append("definition")
        if not c.differentiators:
            missing.append("differentiators")
        if not c.inheritance_rules:
            missing.append("inheritance_rules")
        if not self.active_evidence(c.evidence_ids):
            missing.append("active_witness")
        for parent in c.parents:
            status, why = self.concept_status(parent, seen.copy())
            if status != "licensed":
                missing.extend([f"parent:{parent}:{w}" for w in why] or [f"parent:{parent}"])
        for prereq in c.prerequisites:
            status, why = self.concept_status(prereq, seen.copy())
            if status != "licensed":
                missing.extend([f"prerequisite:{prereq}:{w}" for w in why] or [f"prerequisite:{prereq}"])
        return ("licensed", []) if not missing else ("missing", sorted(set(missing)))

    def rule_status(self, rule_id: str, location: str, on_date: str) -> Tuple[str, List[str]]:
        r = self.rules[rule_id]
        gaps: List[str] = []
        for cid in r.antecedents:
            status, why = self.concept_status(cid)
            if status != "licensed":
                gaps.extend([f"antecedent:{cid}:{w}" for w in why])
        if not self.active_evidence(r.evidence_ids):
            gaps.append("active_rule_witness")
        if location not in r.allowed_locations and "*" not in r.allowed_locations:
            gaps.append("scope_location")
        if r.valid_from and on_date < r.valid_from:
            gaps.append("scope_before_validity")
        if r.valid_until and on_date > r.valid_until:
            gaps.append("scope_after_validity")
        if gaps:
            return "missing", gaps
        return ("licensed" if r.status in {"licensed", "selected"} else r.status), []

    def evaluate_rule(self, rule_id: str, location: str, on_date: str,
                      observed_facts: Iterable[str]) -> Dict[str, object]:
        """Evaluate a licensed rule against a case; unknown conditions stay unknown."""
        license_status, license_gaps = self.rule_status(rule_id, location, on_date)
        if license_status != "licensed":
            return {"status": "unlicensed", "gaps": license_gaps}
        r = self.rules[rule_id]
        facts = set(observed_facts)
        active_blockers = sorted(set(r.blockers) & facts)
        missing_conditions = sorted(set(r.conditions) - facts)
        if active_blockers:
            return {"status": "blocked", "blockers": active_blockers,
                    "missing_conditions": missing_conditions}
        if missing_conditions:
            return {"status": "undetermined", "missing_conditions": missing_conditions,
                    "blockers": []}
        return {"status": "ready_for_inference", "conclusion": r.conclusion,
                "missing_conditions": [], "blockers": []}

    def vector_status(self, vector_id: str, location: str) -> Tuple[str, List[str]]:
        v = self.vectors[vector_id]
        gaps = []
        if not self.active_evidence(v.evidence_ids):
            gaps.append("active_probability_data")
        if v.location not in {location, "*"}:
            gaps.append("scope_location")
        if any(p < 0 or p > 1 for p in v.outcomes.values()):
            gaps.append("invalid_probability")
        if abs(sum(v.outcomes.values()) - 1.0) > 1e-9:
            gaps.append("probabilities_not_normalized")
        return ("licensed", []) if not gaps else ("missing", gaps)

    def case_status(self, case_id: str) -> Tuple[str, List[str]]:
        c = self.cases[case_id]
        if self.active_evidence(c.evidence_ids):
            return "licensed", []
        return "missing", ["active_case_witness"]

    def choose_next_concept(self, goal: Sequence[str], location: str, on_date: str,
                            goal_rules: Sequence[str] = ()) -> Dict[str, object]:
        """Choose the highest-priority unresolved concept or a repair task.

        Missing/withdrawn evidence and scope failures become explicit next steps;
        they never silently license the concept or rule.
        """
        candidates = []
        for cid in goal:
            status, gaps = self.concept_status(cid)
            if status == "licensed":
                continue
            c = self.concepts[cid]
            if any(g.startswith("lineage_cycle") for g in gaps):
                action = "repair_lineage"
            elif "scope_location" in gaps:
                action = "verify_scope"
            elif "active_witness" in gaps or any("active_witness" in g for g in gaps):
                refs = self.concepts[cid].evidence_ids
                action = ("review_withdrawal_and_replace" if any(r in self.withdrawn for r in refs)
                          else "retrieve_or_replace_witness")
            elif any("parent:" in g for g in gaps):
                action = "license_parent_first"
            elif "differentiators" in gaps:
                action = "define_differentiators"
            else:
                action = "complete_concept_certificate"
            # Higher priority first; repair of a blocking prerequisite is preferred.
            score = c.priority + (2.0 if action in {"retrieve_or_replace_witness", "review_withdrawal_and_replace",
                                                      "verify_scope", "license_parent_first"} else 0.0)
            candidates.append((score, cid, action, gaps))
        for rid in goal_rules:
            status, gaps = self.rule_status(rid, location, on_date)
            if status == "licensed":
                continue
            if "scope_location" in gaps or "scope_before_validity" in gaps or "scope_after_validity" in gaps:
                action = "verify_or_extend_rule_scope"
            elif "active_rule_witness" in gaps:
                action = ("review_rule_witness_withdrawal" if any(r in self.withdrawn for r in self.rules[rid].evidence_ids)
                          else "retrieve_or_replace_rule_witness")
            else:
                action = "resolve_rule_prerequisite"
            candidates.append((12.0, f"rule-scope:{rid}", action, gaps))
        if not candidates:
            return {"status": "licensed", "next_concept": None, "action": "answer_or_continue", "reason": []}
        score, cid, action, gaps = sorted(candidates, key=lambda x: (-x[0], x[1]))[0]
        return {"status": "missing", "next_concept": cid, "action": action,
                "score": round(score, 6), "reason": gaps}

    def snapshot(self, goal: Sequence[str], location: str, on_date: str,
                 observed_facts: Optional[Iterable[str]] = None) -> Dict[str, object]:
        next_step = self.choose_next_concept(goal, location, on_date, list(self.rules))
        observed_facts = list(observed_facts or [])
        return {
            "next_step": next_step,
            "concepts": {cid: {"status": self.concept_status(cid)[0], "gaps": self.concept_status(cid)[1]}
                         for cid in goal},
            "rules": {rid: {"status": self.rule_status(rid, location, on_date)[0],
                            "gaps": self.rule_status(rid, location, on_date)[1]} for rid in self.rules},
            "rule_evaluations": {rid: self.evaluate_rule(rid, location, on_date, observed_facts)
                                 for rid in self.rules},
            "vectors": {vid: {"status": self.vector_status(vid, location)[0],
                              "gaps": self.vector_status(vid, location)[1]} for vid in self.vectors},
            "cases": {cid: {"status": self.case_status(cid)[0], "gaps": self.case_status(cid)[1]}
                      for cid in self.cases},
        }


def demo() -> Dict[str, object]:
    e = KnowledgeMatrixEngine()
    for ev in [
        Evidence("w-material", "material", "Observed ice sample", "lab log A", "2026-12-01", "lab-A"),
        Evidence("w-heat", "heat", "Temperature measurement", "sensor S1", "2026-12-01", "lab-A"),
        Evidence("w-transition", "melting", "Repeated melting observations", "study R1", "2026-12-02", "lab-A"),
        Evidence("w-rule", "rule-melt", "Rule support dataset", "study R1", "2026-12-02", "lab-A"),
        Evidence("w-prob", "prob-melt", "Observed outcome frequencies", "dataset P1", "2026-12-02", "lab-A"),
        Evidence("w-case", "case-1", "Before/after sample record", "lab log A", "2026-12-01", "lab-A"),
    ]:
        e.add_evidence(ev)
    e.add_concept(Concept("matter", "matter", [], "Physical substance", ["occupies physical region"],
                          ["w-material"], root=True, inheritance_rules=["root-property-policy-v1"], priority=1))
    e.add_concept(Concept("thermal", "thermal condition", ["matter"], "Condition characterized by temperature",
                          ["measurable temperature state"], ["w-heat"], inheritance_rules=["thermal-inheritance-v1"], priority=3))
    e.add_concept(Concept("phase-change", "phase change", ["matter"], "Transition between material states",
                          ["state differs across interval"], ["w-transition"], prerequisites=["thermal"],
                          inheritance_rules=["transition-inheritance-v1"], priority=10))
    e.rules["R-melt"] = GeneralRule(
        "R-melt", ["matter", "thermal", "phase-change"],
        ["temperature above material-specific threshold", "sufficient duration"],
        ["pressure or composition changes may alter threshold"],
        "melting is supported under the specified conditions", ["w-rule"], ["lab-A"],
        valid_from="2026-01-01", valid_until="2027-12-31", mode="conditional", status="licensed")
    e.vectors["P-melt"] = ProbabilityVector("P-melt", "ice under recorded lab conditions",
        {"melts": 0.92, "does_not_melt": 0.08}, ["w-prob"], "lab-A", calibrated=True)
    e.cases["C-1"] = SpecificCase("C-1", ["sample-1", "heat-source-1"], "melting",
        {"cause": "heat-source-1", "affected": "sample-1", "result": "liquid state"},
        ["temperature above threshold", "sufficient duration"], "2026-12-01", "lab-A", ["w-case"])

    observed_conditions = ["temperature above material-specific threshold", "sufficient duration"]
    baseline = e.snapshot(["phase-change", "thermal"], "lab-A", "2026-12-09", observed_conditions)

    # Missing witness: the concept and dependent rule lose their license.
    e.evidence["w-transition"].active = False
    missing_witness = e.snapshot(["phase-change", "thermal"], "lab-A", "2026-12-09", observed_conditions)
    e.evidence["w-transition"].active = True

    # Withdrawal: withdrawal is recorded and cannot be silently reactivated.
    e.withdraw_evidence("w-transition")
    withdrawn = e.snapshot(["phase-change", "thermal"], "lab-A", "2026-12-09", observed_conditions)

    # Scope change: evidence remains, but the general rule no longer applies elsewhere.
    e.add_evidence(Evidence("w-transition-v2", "melting", "Replacement witness", "study R2",
                            "2026-12-08", "lab-A"))
    e.concepts["phase-change"].evidence_ids = ["w-transition-v2"]
    scope_changed = e.snapshot(["phase-change", "thermal"], "field-B", "2026-12-09", observed_conditions)

    assert baseline["next_step"]["status"] == "licensed"
    assert missing_witness["concepts"]["phase-change"]["status"] == "missing"
    assert missing_witness["rules"]["R-melt"]["status"] == "missing"
    assert withdrawn["next_step"]["action"] == "review_withdrawal_and_replace", withdrawn["next_step"]
    assert scope_changed["next_step"]["action"] == "verify_or_extend_rule_scope"
    assert scope_changed["next_step"]["next_concept"] == "rule-scope:R-melt"
    assert scope_changed["rules"]["R-melt"]["gaps"] == ["scope_location"]
    assert scope_changed["concepts"]["phase-change"]["status"] == "licensed"
    assert baseline["rule_evaluations"]["R-melt"]["status"] == "ready_for_inference"
    assert scope_changed["rule_evaluations"]["R-melt"]["status"] == "unlicensed"
    return {"baseline": baseline, "missing_witness": missing_witness,
            "withdrawn_witness": withdrawn, "scope_changed": scope_changed,
            "checks": "passed"}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--demo", action="store_true", help="run the evidence/scope scenario")
    args = parser.parse_args()
    if not args.demo:
        parser.print_help()
        return
    print(json.dumps(demo(), ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
