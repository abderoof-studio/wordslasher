extends Node
class_name PhonemeLibrary

# Flat phoneme library: all consonants combined with vowels
# No language-specific grouping, all unique sounds

const PHONEMES := {
	 #Single vowels
	"a": preload("res://assets/sound/phonemes/a.wav"),
	"e": preload("res://assets/sound/phonemes/e.wav"),
	"i": preload("res://assets/sound/phonemes/i.wav"),
	"o": preload("res://assets/sound/phonemes/o.wav"),
	"u": preload("res://assets/sound/phonemes/u.wav"),

	#consonants
	"b": preload("res://assets/sound/phonemes/b.wav"),
	"d": preload("res://assets/sound/phonemes/d.wav"),
	"g": preload("res://assets/sound/phonemes/g.wav"),
	"k": preload("res://assets/sound/phonemes/k.wav"),
	"l": preload("res://assets/sound/phonemes/l.wav"),
	"p": preload("res://assets/sound/phonemes/p.wav"),
	"f": preload("res://assets/sound/phonemes/f.wav"),
	"s": preload("res://assets/sound/phonemes/s.wav"),
	"t": preload("res://assets/sound/phonemes/t.wav"),
	"w": preload("res://assets/sound/phonemes/w.wav"),
	
	"ir": preload("res://assets/sound/phonemes/ir.wav"),
	"in": preload("res://assets/sound/phonemes/in.wav"),
	"doh": preload("res://assets/sound/phonemes/doh.wav"),
	"sh": preload("res://assets/sound/phonemes/sh.wav"),
	"th": preload("res://assets/sound/phonemes/th.wav"),
	"ou": preload("res://assets/sound/phonemes/ou.wav"),
	"ear": preload("res://assets/sound/phonemes/ear.wav"),
	
	# B + vowels
	"ba": preload("res://assets/sound/phonemes/ba.wav"),
	"be": preload("res://assets/sound/phonemes/be.wav"),
	"bi": preload("res://assets/sound/phonemes/bi.wav"),
	"bo": preload("res://assets/sound/phonemes/bo.wav"),
	"bu": preload("res://assets/sound/phonemes/bu.wav"),

	# C + vowels
	"ca": preload("res://assets/sound/phonemes/ca.wav"),
	"ce": preload("res://assets/sound/phonemes/ce.wav"),
	"ci": preload("res://assets/sound/phonemes/ci.wav"),
	"co": preload("res://assets/sound/phonemes/co.wav"),
	"cu": preload("res://assets/sound/phonemes/cu.wav"),

	# D + vowels
	"da": preload("res://assets/sound/phonemes/da.wav"),
	"de": preload("res://assets/sound/phonemes/de.wav"),
	"di": preload("res://assets/sound/phonemes/di.wav"),
	"do": preload("res://assets/sound/phonemes/do.wav"),
	"du": preload("res://assets/sound/phonemes/du.wav"),

	# F + vowels
	"fa": preload("res://assets/sound/phonemes/fa.wav"),
	"fe": preload("res://assets/sound/phonemes/fe.wav"),
	"fi": preload("res://assets/sound/phonemes/fi.wav"),
	"fo": preload("res://assets/sound/phonemes/fo.wav"),
	"fu": preload("res://assets/sound/phonemes/fu.wav"),

	# G + vowels
	"ga": preload("res://assets/sound/phonemes/ga.wav"),
	"ge": preload("res://assets/sound/phonemes/ge.wav"),
	"gi": preload("res://assets/sound/phonemes/gi.wav"),
	"go": preload("res://assets/sound/phonemes/go.wav"),
	"gu": preload("res://assets/sound/phonemes/gu.wav"),

	# H + vowels
	"ha": preload("res://assets/sound/phonemes/ha.wav"),
	"he": preload("res://assets/sound/phonemes/he.wav"),
	"hi": preload("res://assets/sound/phonemes/hi.wav"),
	"ho": preload("res://assets/sound/phonemes/ho.wav"),
	"hu": preload("res://assets/sound/phonemes/hu.wav"),

	# J + vowels
	"ja": preload("res://assets/sound/phonemes/ja.wav"),
	"je": preload("res://assets/sound/phonemes/je.wav"),
	"ji": preload("res://assets/sound/phonemes/ji.wav"),
	"jo": preload("res://assets/sound/phonemes/jo.wav"),
	"ju": preload("res://assets/sound/phonemes/ju.wav"),

	# K + vowels
	"ka": preload("res://assets/sound/phonemes/ka.wav"),
	"ke": preload("res://assets/sound/phonemes/ke.wav"),
	"ki": preload("res://assets/sound/phonemes/ki.wav"),
	"ko": preload("res://assets/sound/phonemes/ko.wav"),
	"ku": preload("res://assets/sound/phonemes/ku.wav"),

	# L + vowels
	"la": preload("res://assets/sound/phonemes/la.wav"),
	"le": preload("res://assets/sound/phonemes/le.wav"),
	"li": preload("res://assets/sound/phonemes/li.wav"),
	"lo": preload("res://assets/sound/phonemes/lo.wav"),
	"lu": preload("res://assets/sound/phonemes/lu.wav"),

	# M + vowels
	"ma": preload("res://assets/sound/phonemes/ma.wav"),
	"me": preload("res://assets/sound/phonemes/me.wav"),
	"mi": preload("res://assets/sound/phonemes/mi.wav"),
	"mo": preload("res://assets/sound/phonemes/mo.wav"),
	"mu": preload("res://assets/sound/phonemes/mu.wav"),

	# N + vowels
	"na": preload("res://assets/sound/phonemes/na.wav"),
	"ne": preload("res://assets/sound/phonemes/ne.wav"),
	"ni": preload("res://assets/sound/phonemes/ni.wav"),
	"no": preload("res://assets/sound/phonemes/no.wav"),
	"nu": preload("res://assets/sound/phonemes/nu.wav"),

	# P + vowels
	"pa": preload("res://assets/sound/phonemes/pa.wav"),
	"pe": preload("res://assets/sound/phonemes/pe.wav"),
	"pi": preload("res://assets/sound/phonemes/pi.wav"),
	"po": preload("res://assets/sound/phonemes/po.wav"),
	"pu": preload("res://assets/sound/phonemes/pu.wav"),

	# Q + vowels
	"qa": preload("res://assets/sound/phonemes/qa.wav"),
	"qe": preload("res://assets/sound/phonemes/qe.wav"),
	"qi": preload("res://assets/sound/phonemes/qi.wav"),
	"qo": preload("res://assets/sound/phonemes/qo.wav"),
	"qu": preload("res://assets/sound/phonemes/qu.wav"),

	# R + vowels
	"ra": preload("res://assets/sound/phonemes/ra.wav"),
	"re": preload("res://assets/sound/phonemes/re.wav"),
	"ri": preload("res://assets/sound/phonemes/ri.wav"),
	"ro": preload("res://assets/sound/phonemes/ro.wav"),
	"ru": preload("res://assets/sound/phonemes/ru.wav"),

	# S + vowels
	"sa": preload("res://assets/sound/phonemes/sa.wav"),
	"se": preload("res://assets/sound/phonemes/se.wav"),
	"si": preload("res://assets/sound/phonemes/si.wav"),
	"so": preload("res://assets/sound/phonemes/so.wav"),
	"su": preload("res://assets/sound/phonemes/su.wav"),

	# T + vowels
	"ta": preload("res://assets/sound/phonemes/ta.wav"),
	"te": preload("res://assets/sound/phonemes/te.wav"),
	"ti": preload("res://assets/sound/phonemes/ti.wav"),
	"to": preload("res://assets/sound/phonemes/to.wav"),
	"tu": preload("res://assets/sound/phonemes/tu.wav"),

	# V + vowels
	"va": preload("res://assets/sound/phonemes/va.wav"),
	"ve": preload("res://assets/sound/phonemes/ve.wav"),
	"vi": preload("res://assets/sound/phonemes/vi.wav"),
	"vo": preload("res://assets/sound/phonemes/vo.wav"),
	"vu": preload("res://assets/sound/phonemes/vu.wav"),

	# W + vowels
	"wa": preload("res://assets/sound/phonemes/wa.wav"),
	"we": preload("res://assets/sound/phonemes/we.wav"),
	"wi": preload("res://assets/sound/phonemes/wi.wav"),
	"wo": preload("res://assets/sound/phonemes/wo.wav"),
	"wu": preload("res://assets/sound/phonemes/wu.wav"),

	# Y + vowels
	"ya": preload("res://assets/sound/phonemes/ya.wav"),
	"ye": preload("res://assets/sound/phonemes/ye.wav"),
	"yi": preload("res://assets/sound/phonemes/yi.wav"),
	"yo": preload("res://assets/sound/phonemes/yo.wav"),
	"yu": preload("res://assets/sound/phonemes/yu.wav"),

	# Z + vowels
	"za": preload("res://assets/sound/phonemes/za.wav"),
	"ze": preload("res://assets/sound/phonemes/ze.wav"),
	"zi": preload("res://assets/sound/phonemes/zi.wav"),
	"zo": preload("res://assets/sound/phonemes/zo.wav"),
	"zu": preload("res://assets/sound/phonemes/zu.wav"),
	
	# ===== Consonant + Vowel + L phonemes =====

	# B + vowels + L
	"bal": preload("res://assets/sound/phonemes/bal.wav"),
	"bel": preload("res://assets/sound/phonemes/bel.wav"),
	"bil": preload("res://assets/sound/phonemes/bil.wav"),
	"bol": preload("res://assets/sound/phonemes/bol.wav"),
	"bul": preload("res://assets/sound/phonemes/bul.wav"),

	# C + vowels + L
	"cal": preload("res://assets/sound/phonemes/cal.wav"),
	"cel": preload("res://assets/sound/phonemes/cel.wav"),
	"cil": preload("res://assets/sound/phonemes/cil.wav"),
	"col": preload("res://assets/sound/phonemes/col.wav"),
	"cul": preload("res://assets/sound/phonemes/cul.wav"),

	# D + vowels + L
	"dal": preload("res://assets/sound/phonemes/dal.wav"),
	"del": preload("res://assets/sound/phonemes/del.wav"),
	"dil": preload("res://assets/sound/phonemes/dil.wav"),
	"dol": preload("res://assets/sound/phonemes/dol.wav"),
	"dul": preload("res://assets/sound/phonemes/dul.wav"),

	# F + vowels + L
	"fal": preload("res://assets/sound/phonemes/fal.wav"),
	"fel": preload("res://assets/sound/phonemes/fel.wav"),
	"fil": preload("res://assets/sound/phonemes/fil.wav"),
	"fol": preload("res://assets/sound/phonemes/fol.wav"),
	"ful": preload("res://assets/sound/phonemes/ful.wav"),

	# G + vowels + L
	"gal": preload("res://assets/sound/phonemes/gal.wav"),
	"gel": preload("res://assets/sound/phonemes/gel.wav"),
	"gil": preload("res://assets/sound/phonemes/gil.wav"),
	"gol": preload("res://assets/sound/phonemes/gol.wav"),
	"gul": preload("res://assets/sound/phonemes/gul.wav"),

	# H + vowels + L
	"hal": preload("res://assets/sound/phonemes/hal.wav"),
	"hel": preload("res://assets/sound/phonemes/hel.wav"),
	"hil": preload("res://assets/sound/phonemes/hil.wav"),
	"hol": preload("res://assets/sound/phonemes/hol.wav"),
	"hul": preload("res://assets/sound/phonemes/hul.wav"),

	# J + vowels + L
	"jal": preload("res://assets/sound/phonemes/jal.wav"),
	"jel": preload("res://assets/sound/phonemes/jel.wav"),
	"jil": preload("res://assets/sound/phonemes/jil.wav"),
	"jol": preload("res://assets/sound/phonemes/jol.wav"),
	"jul": preload("res://assets/sound/phonemes/jul.wav"),

	# K + vowels + L
	"kal": preload("res://assets/sound/phonemes/kal.wav"),
	"kel": preload("res://assets/sound/phonemes/kel.wav"),
	"kil": preload("res://assets/sound/phonemes/kil.wav"),
	"kol": preload("res://assets/sound/phonemes/kol.wav"),
	"kul": preload("res://assets/sound/phonemes/kul.wav"),

	# L + vowels + L
	"lal": preload("res://assets/sound/phonemes/lal.wav"),
	"lel": preload("res://assets/sound/phonemes/lel.wav"),
	"lil": preload("res://assets/sound/phonemes/lil.wav"),
	"lol": preload("res://assets/sound/phonemes/lol.wav"),
	"lul": preload("res://assets/sound/phonemes/lul.wav"),

	# M + vowels + L
	"mal": preload("res://assets/sound/phonemes/mal.wav"),
	"mel": preload("res://assets/sound/phonemes/mel.wav"),
	"mil": preload("res://assets/sound/phonemes/mil.wav"),
	"mol": preload("res://assets/sound/phonemes/mol.wav"),
	"mul": preload("res://assets/sound/phonemes/mul.wav"),

	# N + vowels + L
	"nal": preload("res://assets/sound/phonemes/nal.wav"),
	"nel": preload("res://assets/sound/phonemes/nel.wav"),
	"nil": preload("res://assets/sound/phonemes/nil.wav"),
	"nol": preload("res://assets/sound/phonemes/nol.wav"),
	"nul": preload("res://assets/sound/phonemes/null.wav"),

	# P + vowels + L
	"pal": preload("res://assets/sound/phonemes/pal.wav"),
	"pel": preload("res://assets/sound/phonemes/pel.wav"),
	"pil": preload("res://assets/sound/phonemes/pil.wav"),
	"pol": preload("res://assets/sound/phonemes/pol.wav"),
	"pul": preload("res://assets/sound/phonemes/pul.wav"),

	# R + vowels + L
	"ral": preload("res://assets/sound/phonemes/ral.wav"),
	"rel": preload("res://assets/sound/phonemes/rel.wav"),
	"ril": preload("res://assets/sound/phonemes/ril.wav"),
	"rol": preload("res://assets/sound/phonemes/rol.wav"),
	"rul": preload("res://assets/sound/phonemes/rul.wav"),

	# S + vowels + L
	"sal": preload("res://assets/sound/phonemes/sal.wav"),
	"sel": preload("res://assets/sound/phonemes/sel.wav"),
	"sil": preload("res://assets/sound/phonemes/sil.wav"),
	"sol": preload("res://assets/sound/phonemes/sol.wav"),
	"sul": preload("res://assets/sound/phonemes/sul.wav"),

	# T + vowels + L
	"tal": preload("res://assets/sound/phonemes/tal.wav"),
	"tel": preload("res://assets/sound/phonemes/tel.wav"),
	"til": preload("res://assets/sound/phonemes/til.wav"),
	"tol": preload("res://assets/sound/phonemes/tol.wav"),
	"tul": preload("res://assets/sound/phonemes/tul.wav"),

	# V + vowels + L
	"val": preload("res://assets/sound/phonemes/val.wav"),
	"vel": preload("res://assets/sound/phonemes/vel.wav"),
	"vil": preload("res://assets/sound/phonemes/vil.wav"),
	"vol": preload("res://assets/sound/phonemes/vol.wav"),
	"vul": preload("res://assets/sound/phonemes/vul.wav"),

	# W + vowels + L
	"wal": preload("res://assets/sound/phonemes/wal.wav"),
	"wel": preload("res://assets/sound/phonemes/wel.wav"),
	"wil": preload("res://assets/sound/phonemes/wil.wav"),
	"wol": preload("res://assets/sound/phonemes/wol.wav"),
	"wul": preload("res://assets/sound/phonemes/wul.wav"),

	# Y + vowels + L
	"yal": preload("res://assets/sound/phonemes/yal.wav"),
	"yel": preload("res://assets/sound/phonemes/yel.wav"),
	"yil": preload("res://assets/sound/phonemes/yil.wav"),
	"yol": preload("res://assets/sound/phonemes/yol.wav"),
	"yul": preload("res://assets/sound/phonemes/yul.wav"),

	# Z + vowels + L
	"zal": preload("res://assets/sound/phonemes/zal.wav"),
	"zel": preload("res://assets/sound/phonemes/zel.wav"),
	"zil": preload("res://assets/sound/phonemes/zil.wav"),
	"zol": preload("res://assets/sound/phonemes/zol.wav"),
	"zul": preload("res://assets/sound/phonemes/zul.wav"),
	
		# B + vowels + NG
	"bang": preload("res://assets/sound/phonemes/bang.wav"),
	"beng": preload("res://assets/sound/phonemes/beng.wav"),
	"bing": preload("res://assets/sound/phonemes/bing.wav"),
	"bong": preload("res://assets/sound/phonemes/bong.wav"),
	"bung": preload("res://assets/sound/phonemes/bung.wav"),

	# C + vowels + NG
	"cang": preload("res://assets/sound/phonemes/cang.wav"),
	"ceng": preload("res://assets/sound/phonemes/ceng.wav"),
	"cing": preload("res://assets/sound/phonemes/cing.wav"),
	"cong": preload("res://assets/sound/phonemes/cong.wav"),
	"cung": preload("res://assets/sound/phonemes/cung.wav"),

	# D + vowels + NG
	"dang": preload("res://assets/sound/phonemes/dang.wav"),
	"deng": preload("res://assets/sound/phonemes/deng.wav"),
	"ding": preload("res://assets/sound/phonemes/ding.wav"),
	"dong": preload("res://assets/sound/phonemes/dong.wav"),
	"dung": preload("res://assets/sound/phonemes/dung.wav"),

	# F + vowels + NG
	"fang": preload("res://assets/sound/phonemes/fang.wav"),
	"feng": preload("res://assets/sound/phonemes/feng.wav"),
	"fing": preload("res://assets/sound/phonemes/fing.wav"),
	"fong": preload("res://assets/sound/phonemes/fong.wav"),
	"fung": preload("res://assets/sound/phonemes/fung.wav"),

	# G + vowels + NG
	"gang": preload("res://assets/sound/phonemes/gang.wav"),
	"geng": preload("res://assets/sound/phonemes/geng.wav"),
	"ging": preload("res://assets/sound/phonemes/ging.wav"),
	"gong": preload("res://assets/sound/phonemes/gong.wav"),
	"gung": preload("res://assets/sound/phonemes/gung.wav"),

	# H + vowels + NG
	"hang": preload("res://assets/sound/phonemes/hang.wav"),
	"heng": preload("res://assets/sound/phonemes/heng.wav"),
	"hing": preload("res://assets/sound/phonemes/hing.wav"),
	"hong": preload("res://assets/sound/phonemes/hong.wav"),
	"hung": preload("res://assets/sound/phonemes/hung.wav"),

	# J + vowels + NG
	"jang": preload("res://assets/sound/phonemes/jang.wav"),
	"jeng": preload("res://assets/sound/phonemes/jeng.wav"),
	"jing": preload("res://assets/sound/phonemes/jing.wav"),
	"jong": preload("res://assets/sound/phonemes/jong.wav"),
	"jung": preload("res://assets/sound/phonemes/jung.wav"),

	# K + vowels + NG
	"kang": preload("res://assets/sound/phonemes/kang.wav"),
	"keng": preload("res://assets/sound/phonemes/keng.wav"),
	"king": preload("res://assets/sound/phonemes/king.wav"),
	"kong": preload("res://assets/sound/phonemes/kong.wav"),
	"kung": preload("res://assets/sound/phonemes/kung.wav"),

	# L + vowels + NG
	"lang": preload("res://assets/sound/phonemes/lang.wav"),
	"leng": preload("res://assets/sound/phonemes/leng.wav"),
	"ling": preload("res://assets/sound/phonemes/ling.wav"),
	"long": preload("res://assets/sound/phonemes/long.wav"),
	"lung": preload("res://assets/sound/phonemes/lung.wav"),

	# M + vowels + NG
	"mang": preload("res://assets/sound/phonemes/mang.wav"),
	"meng": preload("res://assets/sound/phonemes/meng.wav"),
	"ming": preload("res://assets/sound/phonemes/ming.wav"),
	"mong": preload("res://assets/sound/phonemes/mong.wav"),
	"mung": preload("res://assets/sound/phonemes/mung.wav"),

	# N + vowels + NG
	"nang": preload("res://assets/sound/phonemes/nang.wav"),
	"neng": preload("res://assets/sound/phonemes/neng.wav"),
	"ning": preload("res://assets/sound/phonemes/ning.wav"),
	"nong": preload("res://assets/sound/phonemes/nong.wav"),
	"nung": preload("res://assets/sound/phonemes/nung.wav"),

	# P + vowels + NG
	"pang": preload("res://assets/sound/phonemes/pang.wav"),
	"peng": preload("res://assets/sound/phonemes/peng.wav"),
	"ping": preload("res://assets/sound/phonemes/ping.wav"),
	"pong": preload("res://assets/sound/phonemes/pong.wav"),
	"pung": preload("res://assets/sound/phonemes/pung.wav"),

	# R + vowels + NG
	"rang": preload("res://assets/sound/phonemes/rang.wav"),
	"reng": preload("res://assets/sound/phonemes/reng.wav"),
	"ring": preload("res://assets/sound/phonemes/ring.wav"),
	"rong": preload("res://assets/sound/phonemes/rong.wav"),
	"rung": preload("res://assets/sound/phonemes/rung.wav"),

	# S + vowels + NG
	"sang": preload("res://assets/sound/phonemes/sang.wav"),
	"seng": preload("res://assets/sound/phonemes/seng.wav"),
	"sing": preload("res://assets/sound/phonemes/sing.wav"),
	"song": preload("res://assets/sound/phonemes/song.wav"),
	"sung": preload("res://assets/sound/phonemes/sung.wav"),

	# T + vowels + NG
	"tang": preload("res://assets/sound/phonemes/tang.wav"),
	"teng": preload("res://assets/sound/phonemes/teng.wav"),
	"ting": preload("res://assets/sound/phonemes/ting.wav"),
	"tong": preload("res://assets/sound/phonemes/tong.wav"),
	"tung": preload("res://assets/sound/phonemes/tung.wav"),

	# V + vowels + NG
	"vang": preload("res://assets/sound/phonemes/vang.wav"),
	"veng": preload("res://assets/sound/phonemes/veng.wav"),
	"ving": preload("res://assets/sound/phonemes/ving.wav"),
	"vong": preload("res://assets/sound/phonemes/vong.wav"),
	"vung": preload("res://assets/sound/phonemes/vung.wav"),

	# W + vowels + NG
	"wang": preload("res://assets/sound/phonemes/wang.wav"),
	"weng": preload("res://assets/sound/phonemes/weng.wav"),
	"wing": preload("res://assets/sound/phonemes/wing.wav"),
	"wong": preload("res://assets/sound/phonemes/wong.wav"),
	"wung": preload("res://assets/sound/phonemes/wung.wav"),

	# Y + vowels + NG
	"yang": preload("res://assets/sound/phonemes/yang.wav"),
	"yeng": preload("res://assets/sound/phonemes/yeng.wav"),
	"ying": preload("res://assets/sound/phonemes/ying.wav"),
	"yong": preload("res://assets/sound/phonemes/yong.wav"),
	"yung": preload("res://assets/sound/phonemes/yung.wav"),

	# Z + vowels + NG
	"zang": preload("res://assets/sound/phonemes/zang.wav"),
	"zeng": preload("res://assets/sound/phonemes/zeng.wav"),
	"zing": preload("res://assets/sound/phonemes/zing.wav"),
	"zong": preload("res://assets/sound/phonemes/zong.wav"),
	"zung": preload("res://assets/sound/phonemes/zung.wav"),
	
		## B + L + vowels
	#"bla": preload("res://assets/sound/phonemes/bla.wav"),
	#"ble": preload("res://assets/sound/phonemes/ble.wav"),
	#"bli": preload("res://assets/sound/phonemes/bli.wav"),
	#"blo": preload("res://assets/sound/phonemes/blo.wav"),
	#"blu": preload("res://assets/sound/phonemes/blu.wav"),
#
	## C + L + vowels
	#"cla": preload("res://assets/sound/phonemes/cla.wav"),
	#"cle": preload("res://assets/sound/phonemes/cle.wav"),
	#"cli": preload("res://assets/sound/phonemes/cli.wav"),
	#"clo": preload("res://assets/sound/phonemes/clo.wav"),
	#"clu": preload("res://assets/sound/phonemes/clu.wav"),
#
	## D + L + vowels
	#"dla": preload("res://assets/sound/phonemes/dla.wav"),
	#"dle": preload("res://assets/sound/phonemes/dle.wav"),
	#"dli": preload("res://assets/sound/phonemes/dli.wav"),
	#"dlo": preload("res://assets/sound/phonemes/dlo.wav"),
	#"dlu": preload("res://assets/sound/phonemes/dlu.wav"),
#
	## F + L + vowels
	#"fla": preload("res://assets/sound/phonemes/fla.wav"),
	#"fle": preload("res://assets/sound/phonemes/fle.wav"),
	#"fli": preload("res://assets/sound/phonemes/fli.wav"),
	#"flo": preload("res://assets/sound/phonemes/flo.wav"),
	#"flu": preload("res://assets/sound/phonemes/flu.wav"),
#
	## G + L + vowels
	#"gla": preload("res://assets/sound/phonemes/gla.wav"),
	#"gle": preload("res://assets/sound/phonemes/gle.wav"),
	#"gli": preload("res://assets/sound/phonemes/gli.wav"),
	#"glo": preload("res://assets/sound/phonemes/glo.wav"),
	#"glu": preload("res://assets/sound/phonemes/glu.wav"),
#
	## H + L + vowels
	#"hla": preload("res://assets/sound/phonemes/hla.wav"),
	#"hle": preload("res://assets/sound/phonemes/hle.wav"),
	#"hli": preload("res://assets/sound/phonemes/hli.wav"),
	#"hlo": preload("res://assets/sound/phonemes/hlo.wav"),
	#"hlu": preload("res://assets/sound/phonemes/hlu.wav"),
#
	## J + L + vowels
	#"jla": preload("res://assets/sound/phonemes/jla.wav"),
	#"jle": preload("res://assets/sound/phonemes/jle.wav"),
	#"jli": preload("res://assets/sound/phonemes/jli.wav"),
	#"jlo": preload("res://assets/sound/phonemes/jlo.wav"),
	#"jlu": preload("res://assets/sound/phonemes/jlu.wav"),
#
	## K + L + vowels
	#"kla": preload("res://assets/sound/phonemes/kla.wav"),
	#"kle": preload("res://assets/sound/phonemes/kle.wav"),
	#"kli": preload("res://assets/sound/phonemes/kli.wav"),
	#"klo": preload("res://assets/sound/phonemes/klo.wav"),
	#"klu": preload("res://assets/sound/phonemes/klu.wav"),
#
	## L + L + vowels
	#"lla": preload("res://assets/sound/phonemes/lla.wav"),
	#"lle": preload("res://assets/sound/phonemes/lle.wav"),
	#"lli": preload("res://assets/sound/phonemes/lli.wav"),
	#"llo": preload("res://assets/sound/phonemes/llo.wav"),
	#"llu": preload("res://assets/sound/phonemes/llu.wav"),
#
	## M + L + vowels
	#"mla": preload("res://assets/sound/phonemes/mla.wav"),
	#"mle": preload("res://assets/sound/phonemes/mle.wav"),
	#"mli": preload("res://assets/sound/phonemes/mli.wav"),
	#"mlo": preload("res://assets/sound/phonemes/mlo.wav"),
	#"mlu": preload("res://assets/sound/phonemes/mlu.wav"),
#
	## N + L + vowels
	#"nla": preload("res://assets/sound/phonemes/nla.wav"),
	#"nle": preload("res://assets/sound/phonemes/nle.wav"),
	#"nli": preload("res://assets/sound/phonemes/nli.wav"),
	#"nlo": preload("res://assets/sound/phonemes/nlo.wav"),
	#"nlu": preload("res://assets/sound/phonemes/nlu.wav"),
#
	## P + L + vowels
	#"pla": preload("res://assets/sound/phonemes/pla.wav"),
	#"ple": preload("res://assets/sound/phonemes/ple.wav"),
	#"pli": preload("res://assets/sound/phonemes/pli.wav"),
	#"plo": preload("res://assets/sound/phonemes/plo.wav"),
	#"plu": preload("res://assets/sound/phonemes/plu.wav"),
#
	## R + L + vowels
	#"rla": preload("res://assets/sound/phonemes/rla.wav"),
	#"rle": preload("res://assets/sound/phonemes/rle.wav"),
	#"rli": preload("res://assets/sound/phonemes/rli.wav"),
	#"rlo": preload("res://assets/sound/phonemes/rlo.wav"),
	#"rlu": preload("res://assets/sound/phonemes/rlu.wav"),
#
	## S + L + vowels
	#"sla": preload("res://assets/sound/phonemes/sla.wav"),
	#"sle": preload("res://assets/sound/phonemes/sle.wav"),
	#"sli": preload("res://assets/sound/phonemes/sli.wav"),
	#"slo": preload("res://assets/sound/phonemes/slo.wav"),
	#"slu": preload("res://assets/sound/phonemes/slu.wav"),
#
	## T + L + vowels
	#"tla": preload("res://assets/sound/phonemes/tla.wav"),
	#"tle": preload("res://assets/sound/phonemes/tle.wav"),
	#"tli": preload("res://assets/sound/phonemes/tli.wav"),
	#"tlo": preload("res://assets/sound/phonemes/tlo.wav"),
	#"tlu": preload("res://assets/sound/phonemes/tlu.wav"),
#
	## V + L + vowels
	#"vla": preload("res://assets/sound/phonemes/vla.wav"),
	#"vle": preload("res://assets/sound/phonemes/vle.wav"),
	#"vli": preload("res://assets/sound/phonemes/vli.wav"),
	#"vlo": preload("res://assets/sound/phonemes/vlo.wav"),
	#"vlu": preload("res://assets/sound/phonemes/vlu.wav"),
#
	## W + L + vowels
	#"wla": preload("res://assets/sound/phonemes/wla.wav"),
	#"wle": preload("res://assets/sound/phonemes/wle.wav"),
	#"wli": preload("res://assets/sound/phonemes/wli.wav"),
	#"wlo": preload("res://assets/sound/phonemes/wlo.wav"),
	#"wlu": preload("res://assets/sound/phonemes/wlu.wav"),
#
	## Y + L + vowels
	#"yla": preload("res://assets/sound/phonemes/yla.wav"),
	#"yle": preload("res://assets/sound/phonemes/yle.wav"),
	#"yli": preload("res://assets/sound/phonemes/yli.wav"),
	#"ylo": preload("res://assets/sound/phonemes/ylo.wav"),
	#"ylu": preload("res://assets/sound/phonemes/ylu.wav"),
#
	## Z + L + vowels
	#"zla": preload("res://assets/sound/phonemes/zla.wav"),
	#"zle": preload("res://assets/sound/phonemes/zle.wav"),
	#"zli": preload("res://assets/sound/phonemes/zli.wav"),
	#"zlo": preload("res://assets/sound/phonemes/zlo.wav"),
	#"zlu": preload("res://assets/sound/phonemes/zlu.wav"),
	#
		## B + R + vowels
	#"bra": preload("res://assets/sound/phonemes/bra.wav"),
	#"bre": preload("res://assets/sound/phonemes/bre.wav"),
	#"bri": preload("res://assets/sound/phonemes/bri.wav"),
	#"bro": preload("res://assets/sound/phonemes/bro.wav"),
	#"bru": preload("res://assets/sound/phonemes/bru.wav"),
#
	## C + R + vowels
	#"cra": preload("res://assets/sound/phonemes/cra.wav"),
	#"cre": preload("res://assets/sound/phonemes/cre.wav"),
	#"cri": preload("res://assets/sound/phonemes/cri.wav"),
	#"cro": preload("res://assets/sound/phonemes/cro.wav"),
	#"cru": preload("res://assets/sound/phonemes/cru.wav"),
#
	## D + R + vowels
	#"dra": preload("res://assets/sound/phonemes/dra.wav"),
	#"dre": preload("res://assets/sound/phonemes/dre.wav"),
	#"dri": preload("res://assets/sound/phonemes/dri.wav"),
	#"dro": preload("res://assets/sound/phonemes/dro.wav"),
	#"dru": preload("res://assets/sound/phonemes/dru.wav"),
#
	## F + R + vowels
	#"fra": preload("res://assets/sound/phonemes/fra.wav"),
	#"fre": preload("res://assets/sound/phonemes/fre.wav"),
	#"fri": preload("res://assets/sound/phonemes/fri.wav"),
	#"fro": preload("res://assets/sound/phonemes/fro.wav"),
	#"fru": preload("res://assets/sound/phonemes/fru.wav"),
#
	## G + R + vowels
	#"gra": preload("res://assets/sound/phonemes/gra.wav"),
	#"gre": preload("res://assets/sound/phonemes/gre.wav"),
	#"gri": preload("res://assets/sound/phonemes/gri.wav"),
	#"gro": preload("res://assets/sound/phonemes/gro.wav"),
	#"gru": preload("res://assets/sound/phonemes/gru.wav"),
#
	## H + R + vowels
	#"hra": preload("res://assets/sound/phonemes/hra.wav"),
	#"hre": preload("res://assets/sound/phonemes/hre.wav"),
	#"hri": preload("res://assets/sound/phonemes/hri.wav"),
	#"hro": preload("res://assets/sound/phonemes/hro.wav"),
	#"hru": preload("res://assets/sound/phonemes/hru.wav"),
#
	## J + R + vowels
	#"jra": preload("res://assets/sound/phonemes/jra.wav"),
	#"jre": preload("res://assets/sound/phonemes/jre.wav"),
	#"jri": preload("res://assets/sound/phonemes/jri.wav"),
	#"jro": preload("res://assets/sound/phonemes/jro.wav"),
	#"jru": preload("res://assets/sound/phonemes/jru.wav"),
#
	## K + R + vowels
	#"kra": preload("res://assets/sound/phonemes/kra.wav"),
	#"kre": preload("res://assets/sound/phonemes/kre.wav"),
	#"kri": preload("res://assets/sound/phonemes/kri.wav"),
	#"kro": preload("res://assets/sound/phonemes/kro.wav"),
	#"kru": preload("res://assets/sound/phonemes/kru.wav"),
#
	## L + R + vowels
	#"lra": preload("res://assets/sound/phonemes/lra.wav"),
	#"lre": preload("res://assets/sound/phonemes/lre.wav"),
	#"lri": preload("res://assets/sound/phonemes/lri.wav"),
	#"lro": preload("res://assets/sound/phonemes/lro.wav"),
	#"lru": preload("res://assets/sound/phonemes/lru.wav"),
#
	## M + R + vowels
	#"mra": preload("res://assets/sound/phonemes/mra.wav"),
	#"mre": preload("res://assets/sound/phonemes/mre.wav"),
	#"mri": preload("res://assets/sound/phonemes/mri.wav"),
	#"mro": preload("res://assets/sound/phonemes/mro.wav"),
	#"mru": preload("res://assets/sound/phonemes/mru.wav"),
#
	## N + R + vowels
	#"nra": preload("res://assets/sound/phonemes/nra.wav"),
	#"nre": preload("res://assets/sound/phonemes/nre.wav"),
	#"nri": preload("res://assets/sound/phonemes/nri.wav"),
	#"nro": preload("res://assets/sound/phonemes/nro.wav"),
	#"nru": preload("res://assets/sound/phonemes/nru.wav"),
#
	## P + R + vowels
	#"pra": preload("res://assets/sound/phonemes/pra.wav"),
	#"pre": preload("res://assets/sound/phonemes/pre.wav"),
	#"pri": preload("res://assets/sound/phonemes/pri.wav"),
	#"pro": preload("res://assets/sound/phonemes/pro.wav"),
	#"pru": preload("res://assets/sound/phonemes/pru.wav"),
#
	## R + R + vowels
	#"rra": preload("res://assets/sound/phonemes/rra.wav"),
	#"rre": preload("res://assets/sound/phonemes/rre.wav"),
	#"rri": preload("res://assets/sound/phonemes/rri.wav"),
	#"rro": preload("res://assets/sound/phonemes/rro.wav"),
	#"rru": preload("res://assets/sound/phonemes/rru.wav"),
#
	## S + R + vowels
	#"sra": preload("res://assets/sound/phonemes/sra.wav"),
	#"sre": preload("res://assets/sound/phonemes/sre.wav"),
	#"sri": preload("res://assets/sound/phonemes/sri.wav"),
	#"sro": preload("res://assets/sound/phonemes/sro.wav"),
	#"sru": preload("res://assets/sound/phonemes/sru.wav"),
#
	## T + R + vowels
	#"tra": preload("res://assets/sound/phonemes/tra.wav"),
	#"tre": preload("res://assets/sound/phonemes/tre.wav"),
	#"tri": preload("res://assets/sound/phonemes/tri.wav"),
	#"tro": preload("res://assets/sound/phonemes/tro.wav"),
	#"tru": preload("res://assets/sound/phonemes/tru.wav"),
#
	## V + R + vowels
	#"vra": preload("res://assets/sound/phonemes/vra.wav"),
	#"vre": preload("res://assets/sound/phonemes/vre.wav"),
	#"vri": preload("res://assets/sound/phonemes/vri.wav"),
	#"vro": preload("res://assets/sound/phonemes/vro.wav"),
	#"vru": preload("res://assets/sound/phonemes/vru.wav"),
#
	## W + R + vowels
	#"wra": preload("res://assets/sound/phonemes/wra.wav"),
	#"wre": preload("res://assets/sound/phonemes/wre.wav"),
	#"wri": preload("res://assets/sound/phonemes/wri.wav"),
	#"wro": preload("res://assets/sound/phonemes/wro.wav"),
	#"wru": preload("res://assets/sound/phonemes/wru.wav"),
#
	## Y + R + vowels
	#"yra": preload("res://assets/sound/phonemes/yra.wav"),
	#"yre": preload("res://assets/sound/phonemes/yre.wav"),
	#"yri": preload("res://assets/sound/phonemes/yri.wav"),
	#"yro": preload("res://assets/sound/phonemes/yro.wav"),
	#"yru": preload("res://assets/sound/phonemes/yru.wav"),
#
	## Z + R + vowels
	#"zra": preload("res://assets/sound/phonemes/zra.wav"),
	#"zre": preload("res://assets/sound/phonemes/zre.wav"),
	#"zri": preload("res://assets/sound/phonemes/zri.wav"),
	#"zro": preload("res://assets/sound/phonemes/zro.wav"),
	#"zru": preload("res://assets/sound/phonemes/zru.wav"),
#


}
