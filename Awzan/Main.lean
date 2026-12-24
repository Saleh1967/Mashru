import Awzan.Awzan
import Awzan.AwzanAsl
import Awzan.AwzanBitat
import Awzan.AwzanDalala
import Awzan.AwzanDayn
import Awzan.AwzanFasl
import Awzan.AwzanFaslJadwal
import Awzan.AwzanHall
import Awzan.AwzanIrab
import Awzan.AwzanIsnad
import Awzan.AwzanIstiqra
import Awzan.AwzanJins
import Awzan.AwzanJinsShajara
import Awzan.AwzanJinsTawsi
import Awzan.AwzanJumla
import Awzan.AwzanKull
import Awzan.AwzanKullFahs_AWN
import Awzan.AwzanKullFahs_QAC
import Awzan.AwzanKullFahs_istifa
import Awzan.AwzanKullFahs_lane
import Awzan.AwzanKullFahs_mukhassas
import Awzan.AwzanKullFahs_mushaf
import Awzan.AwzanMaqati2c
import Awzan.AwzanMughlaq
import Awzan.AwzanQT
import Awzan.AwzanQaida
import Awzan.AwzanQanun
import Awzan.AwzanQanunData
import Awzan.AwzanQawanin
import Awzan.AwzanQina
import Awzan.AwzanRabt116
import Awzan.AwzanSLGE
import Awzan.AwzanTabaqat
import Awzan.AwzanTarkib
import Awzan.AwzanTasnif
import Awzan.AwzanTasnifJadwal
import Awzan.AwzanTawfiq
import Awzan.AwzanTayy
import Awzan.AwzanWazn
import Awzan.JadwalIsnad
import Awzan.TarkibJadwal

/-! # جذرُ تنفيذيّ الأوزان (v2–v22): يستورد كلَّ وحدات `Awzan` فتصير موظَّفةً (tahaqquq/test_tawzif.py)، ويشغّل
برامجَ الفحص التي كانت تُشغَّل بـ`lean --run`: `lake exe awzan <اسم>`. -/

def main (args : List String) : IO Unit := do
  match args with
  | ["fahs_AWN", p] => fahs_AWN p
  | ["fahs_QAC", p] => fahs_QAC p
  | ["fahs_istifa", p] => fahs_istifa p
  | ["fahs_lane", p] => fahs_lane p
  | ["fahs_mukhassas", p] => fahs_mukhassas p
  | ["fahs_mushaf", p] => fahs_mushaf p
  | ["jadwal_isnad"] => jadwal_isnad
  | _ => IO.println "الاستعمال: lake exe awzan jadwal_isnad | fahs_<AWN|QAC|istifa|lane|mukhassas|mushaf> <ملفّ الكلمات>"
