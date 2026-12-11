import Base

# Ent: the HTML5 named character references CommonMark knows, each
# name (without its ";") and the code points it stands for. Written by
# gen/Entities.bend from commonmark-hs 0.2.6.1's table; do not edit.

type ent.E is Data:
  ent.E{+name: String, +cps: List<&2, U32>}

def ent.if(-A: Data, b: Bool, t: Unit -> A, e: Unit -> A) -> A:
  match b:
    case True{}:
      t(Unit{})
    case False{}:
      e(Unit{})

def ent.b.A() -> List<&2, ent.E>:
  [ ent.E{"Aacute", [193]}
  , ent.E{"Abreve", [258]}
  , ent.E{"Acirc", [194]}
  , ent.E{"Acy", [1040]}
  , ent.E{"AElig", [198]}
  , ent.E{"Afr", [120068]}
  , ent.E{"Agrave", [192]}
  , ent.E{"Alpha", [913]}
  , ent.E{"Amacr", [256]}
  , ent.E{"AMP", [38]}
  , ent.E{"And", [10835]}
  , ent.E{"Aogon", [260]}
  , ent.E{"Aopf", [120120]}
  , ent.E{"ApplyFunction", [8289]}
  , ent.E{"Aring", [197]}
  , ent.E{"Ascr", [119964]}
  , ent.E{"Assign", [8788]}
  , ent.E{"Atilde", [195]}
  , ent.E{"Auml", [196]} ]

def ent.b.B() -> List<&2, ent.E>:
  [ ent.E{"Backslash", [8726]}
  , ent.E{"Barv", [10983]}
  , ent.E{"Barwed", [8966]}
  , ent.E{"Bcy", [1041]}
  , ent.E{"Because", [8757]}
  , ent.E{"Bernoullis", [8492]}
  , ent.E{"Beta", [914]}
  , ent.E{"Bfr", [120069]}
  , ent.E{"Bopf", [120121]}
  , ent.E{"Breve", [728]}
  , ent.E{"Bscr", [8492]}
  , ent.E{"Bumpeq", [8782]} ]

def ent.b.C() -> List<&2, ent.E>:
  [ ent.E{"Cacute", [262]}
  , ent.E{"Cap", [8914]}
  , ent.E{"CapitalDifferentialD", [8517]}
  , ent.E{"Cayleys", [8493]}
  , ent.E{"Ccaron", [268]}
  , ent.E{"Ccedil", [199]}
  , ent.E{"Ccirc", [264]}
  , ent.E{"Cconint", [8752]}
  , ent.E{"Cdot", [266]}
  , ent.E{"Cedilla", [184]}
  , ent.E{"CenterDot", [183]}
  , ent.E{"Cfr", [8493]}
  , ent.E{"CHcy", [1063]}
  , ent.E{"Chi", [935]}
  , ent.E{"CircleDot", [8857]}
  , ent.E{"CircleMinus", [8854]}
  , ent.E{"CirclePlus", [8853]}
  , ent.E{"CircleTimes", [8855]}
  , ent.E{"ClockwiseContourIntegral", [8754]}
  , ent.E{"CloseCurlyDoubleQuote", [8221]}
  , ent.E{"CloseCurlyQuote", [8217]}
  , ent.E{"Colon", [8759]}
  , ent.E{"Colone", [10868]}
  , ent.E{"Congruent", [8801]}
  , ent.E{"Conint", [8751]}
  , ent.E{"ContourIntegral", [8750]}
  , ent.E{"Copf", [8450]}
  , ent.E{"Coproduct", [8720]}
  , ent.E{"COPY", [169]}
  , ent.E{"CounterClockwiseContourIntegral", [8755]}
  , ent.E{"Cross", [10799]}
  , ent.E{"Cscr", [119966]}
  , ent.E{"Cup", [8915]}
  , ent.E{"CupCap", [8781]} ]

def ent.b.D() -> List<&2, ent.E>:
  [ ent.E{"Dagger", [8225]}
  , ent.E{"Darr", [8609]}
  , ent.E{"Dashv", [10980]}
  , ent.E{"Dcaron", [270]}
  , ent.E{"Dcy", [1044]}
  , ent.E{"DD", [8517]}
  , ent.E{"DDotrahd", [10513]}
  , ent.E{"Del", [8711]}
  , ent.E{"Delta", [916]}
  , ent.E{"Dfr", [120071]}
  , ent.E{"DiacriticalAcute", [180]}
  , ent.E{"DiacriticalDot", [729]}
  , ent.E{"DiacriticalDoubleAcute", [733]}
  , ent.E{"DiacriticalGrave", [96]}
  , ent.E{"DiacriticalTilde", [732]}
  , ent.E{"Diamond", [8900]}
  , ent.E{"DifferentialD", [8518]}
  , ent.E{"DJcy", [1026]}
  , ent.E{"Dopf", [120123]}
  , ent.E{"Dot", [168]}
  , ent.E{"DotDot", [8412]}
  , ent.E{"DotEqual", [8784]}
  , ent.E{"DoubleContourIntegral", [8751]}
  , ent.E{"DoubleDot", [168]}
  , ent.E{"DoubleDownArrow", [8659]}
  , ent.E{"DoubleLeftArrow", [8656]}
  , ent.E{"DoubleLeftRightArrow", [8660]}
  , ent.E{"DoubleLeftTee", [10980]}
  , ent.E{"DoubleLongLeftArrow", [10232]}
  , ent.E{"DoubleLongLeftRightArrow", [10234]}
  , ent.E{"DoubleLongRightArrow", [10233]}
  , ent.E{"DoubleRightArrow", [8658]}
  , ent.E{"DoubleRightTee", [8872]}
  , ent.E{"DoubleUpArrow", [8657]}
  , ent.E{"DoubleUpDownArrow", [8661]}
  , ent.E{"DoubleVerticalBar", [8741]}
  , ent.E{"DownArrow", [8595]}
  , ent.E{"Downarrow", [8659]}
  , ent.E{"DownArrowBar", [10515]}
  , ent.E{"DownArrowUpArrow", [8693]}
  , ent.E{"DownBreve", [785]}
  , ent.E{"DownLeftRightVector", [10576]}
  , ent.E{"DownLeftTeeVector", [10590]}
  , ent.E{"DownLeftVector", [8637]}
  , ent.E{"DownLeftVectorBar", [10582]}
  , ent.E{"DownRightTeeVector", [10591]}
  , ent.E{"DownRightVector", [8641]}
  , ent.E{"DownRightVectorBar", [10583]}
  , ent.E{"DownTee", [8868]}
  , ent.E{"DownTeeArrow", [8615]}
  , ent.E{"Dscr", [119967]}
  , ent.E{"DScy", [1029]}
  , ent.E{"Dstrok", [272]}
  , ent.E{"DZcy", [1039]} ]

def ent.b.E() -> List<&2, ent.E>:
  [ ent.E{"Eacute", [201]}
  , ent.E{"Ecaron", [282]}
  , ent.E{"Ecirc", [202]}
  , ent.E{"Ecy", [1069]}
  , ent.E{"Edot", [278]}
  , ent.E{"Efr", [120072]}
  , ent.E{"Egrave", [200]}
  , ent.E{"Element", [8712]}
  , ent.E{"Emacr", [274]}
  , ent.E{"EmptySmallSquare", [9723]}
  , ent.E{"EmptyVerySmallSquare", [9643]}
  , ent.E{"ENG", [330]}
  , ent.E{"Eogon", [280]}
  , ent.E{"Eopf", [120124]}
  , ent.E{"Epsilon", [917]}
  , ent.E{"Equal", [10869]}
  , ent.E{"EqualTilde", [8770]}
  , ent.E{"Equilibrium", [8652]}
  , ent.E{"Escr", [8496]}
  , ent.E{"Esim", [10867]}
  , ent.E{"Eta", [919]}
  , ent.E{"ETH", [208]}
  , ent.E{"Euml", [203]}
  , ent.E{"Exists", [8707]}
  , ent.E{"ExponentialE", [8519]} ]

def ent.b.F() -> List<&2, ent.E>:
  [ ent.E{"Fcy", [1060]}
  , ent.E{"Ffr", [120073]}
  , ent.E{"FilledSmallSquare", [9724]}
  , ent.E{"FilledVerySmallSquare", [9642]}
  , ent.E{"Fopf", [120125]}
  , ent.E{"ForAll", [8704]}
  , ent.E{"Fouriertrf", [8497]}
  , ent.E{"Fscr", [8497]} ]

def ent.b.G() -> List<&2, ent.E>:
  [ ent.E{"Gamma", [915]}
  , ent.E{"Gammad", [988]}
  , ent.E{"Gbreve", [286]}
  , ent.E{"Gcedil", [290]}
  , ent.E{"Gcirc", [284]}
  , ent.E{"Gcy", [1043]}
  , ent.E{"Gdot", [288]}
  , ent.E{"Gfr", [120074]}
  , ent.E{"Gg", [8921]}
  , ent.E{"GJcy", [1027]}
  , ent.E{"Gopf", [120126]}
  , ent.E{"GreaterEqual", [8805]}
  , ent.E{"GreaterEqualLess", [8923]}
  , ent.E{"GreaterFullEqual", [8807]}
  , ent.E{"GreaterGreater", [10914]}
  , ent.E{"GreaterLess", [8823]}
  , ent.E{"GreaterSlantEqual", [10878]}
  , ent.E{"GreaterTilde", [8819]}
  , ent.E{"Gscr", [119970]}
  , ent.E{"GT", [62]}
  , ent.E{"Gt", [8811]} ]

def ent.b.H() -> List<&2, ent.E>:
  [ ent.E{"Hacek", [711]}
  , ent.E{"HARDcy", [1066]}
  , ent.E{"Hat", [94]}
  , ent.E{"Hcirc", [292]}
  , ent.E{"Hfr", [8460]}
  , ent.E{"HilbertSpace", [8459]}
  , ent.E{"Hopf", [8461]}
  , ent.E{"HorizontalLine", [9472]}
  , ent.E{"Hscr", [8459]}
  , ent.E{"Hstrok", [294]}
  , ent.E{"HumpDownHump", [8782]}
  , ent.E{"HumpEqual", [8783]} ]

def ent.b.I() -> List<&2, ent.E>:
  [ ent.E{"Iacute", [205]}
  , ent.E{"Icirc", [206]}
  , ent.E{"Icy", [1048]}
  , ent.E{"Idot", [304]}
  , ent.E{"IEcy", [1045]}
  , ent.E{"Ifr", [8465]}
  , ent.E{"Igrave", [204]}
  , ent.E{"IJlig", [306]}
  , ent.E{"Im", [8465]}
  , ent.E{"Imacr", [298]}
  , ent.E{"ImaginaryI", [8520]}
  , ent.E{"Implies", [8658]}
  , ent.E{"Int", [8748]}
  , ent.E{"Integral", [8747]}
  , ent.E{"Intersection", [8898]}
  , ent.E{"InvisibleComma", [8291]}
  , ent.E{"InvisibleTimes", [8290]}
  , ent.E{"IOcy", [1025]}
  , ent.E{"Iogon", [302]}
  , ent.E{"Iopf", [120128]}
  , ent.E{"Iota", [921]}
  , ent.E{"Iscr", [8464]}
  , ent.E{"Itilde", [296]}
  , ent.E{"Iukcy", [1030]}
  , ent.E{"Iuml", [207]} ]

def ent.b.J() -> List<&2, ent.E>:
  [ ent.E{"Jcirc", [308]}
  , ent.E{"Jcy", [1049]}
  , ent.E{"Jfr", [120077]}
  , ent.E{"Jopf", [120129]}
  , ent.E{"Jscr", [119973]}
  , ent.E{"Jsercy", [1032]}
  , ent.E{"Jukcy", [1028]} ]

def ent.b.K() -> List<&2, ent.E>:
  [ ent.E{"Kappa", [922]}
  , ent.E{"Kcedil", [310]}
  , ent.E{"Kcy", [1050]}
  , ent.E{"Kfr", [120078]}
  , ent.E{"KHcy", [1061]}
  , ent.E{"KJcy", [1036]}
  , ent.E{"Kopf", [120130]}
  , ent.E{"Kscr", [119974]} ]

def ent.b.L() -> List<&2, ent.E>:
  [ ent.E{"Lacute", [313]}
  , ent.E{"Lambda", [923]}
  , ent.E{"Lang", [10218]}
  , ent.E{"Laplacetrf", [8466]}
  , ent.E{"Larr", [8606]}
  , ent.E{"Lcaron", [317]}
  , ent.E{"Lcedil", [315]}
  , ent.E{"Lcy", [1051]}
  , ent.E{"LeftAngleBracket", [10216]}
  , ent.E{"LeftArrow", [8592]}
  , ent.E{"Leftarrow", [8656]}
  , ent.E{"LeftArrowBar", [8676]}
  , ent.E{"LeftArrowRightArrow", [8646]}
  , ent.E{"LeftCeiling", [8968]}
  , ent.E{"LeftDoubleBracket", [10214]}
  , ent.E{"LeftDownTeeVector", [10593]}
  , ent.E{"LeftDownVector", [8643]}
  , ent.E{"LeftDownVectorBar", [10585]}
  , ent.E{"LeftFloor", [8970]}
  , ent.E{"LeftRightArrow", [8596]}
  , ent.E{"Leftrightarrow", [8660]}
  , ent.E{"LeftRightVector", [10574]}
  , ent.E{"LeftTee", [8867]}
  , ent.E{"LeftTeeArrow", [8612]}
  , ent.E{"LeftTeeVector", [10586]}
  , ent.E{"LeftTriangle", [8882]}
  , ent.E{"LeftTriangleBar", [10703]}
  , ent.E{"LeftTriangleEqual", [8884]}
  , ent.E{"LeftUpDownVector", [10577]}
  , ent.E{"LeftUpTeeVector", [10592]}
  , ent.E{"LeftUpVector", [8639]}
  , ent.E{"LeftUpVectorBar", [10584]}
  , ent.E{"LeftVector", [8636]}
  , ent.E{"LeftVectorBar", [10578]}
  , ent.E{"LessEqualGreater", [8922]}
  , ent.E{"LessFullEqual", [8806]}
  , ent.E{"LessGreater", [8822]}
  , ent.E{"LessLess", [10913]}
  , ent.E{"LessSlantEqual", [10877]}
  , ent.E{"LessTilde", [8818]}
  , ent.E{"Lfr", [120079]}
  , ent.E{"LJcy", [1033]}
  , ent.E{"Ll", [8920]}
  , ent.E{"Lleftarrow", [8666]}
  , ent.E{"Lmidot", [319]}
  , ent.E{"LongLeftArrow", [10229]}
  , ent.E{"Longleftarrow", [10232]}
  , ent.E{"LongLeftRightArrow", [10231]}
  , ent.E{"Longleftrightarrow", [10234]}
  , ent.E{"LongRightArrow", [10230]}
  , ent.E{"Longrightarrow", [10233]}
  , ent.E{"Lopf", [120131]}
  , ent.E{"LowerLeftArrow", [8601]}
  , ent.E{"LowerRightArrow", [8600]}
  , ent.E{"Lscr", [8466]}
  , ent.E{"Lsh", [8624]}
  , ent.E{"Lstrok", [321]}
  , ent.E{"LT", [60]}
  , ent.E{"Lt", [8810]} ]

def ent.b.M() -> List<&2, ent.E>:
  [ ent.E{"Map", [10501]}
  , ent.E{"Mcy", [1052]}
  , ent.E{"MediumSpace", [8287]}
  , ent.E{"Mellintrf", [8499]}
  , ent.E{"Mfr", [120080]}
  , ent.E{"MinusPlus", [8723]}
  , ent.E{"Mopf", [120132]}
  , ent.E{"Mscr", [8499]}
  , ent.E{"Mu", [924]} ]

def ent.b.N() -> List<&2, ent.E>:
  [ ent.E{"Nacute", [323]}
  , ent.E{"Ncaron", [327]}
  , ent.E{"Ncedil", [325]}
  , ent.E{"Ncy", [1053]}
  , ent.E{"NegativeMediumSpace", [8203]}
  , ent.E{"NegativeThickSpace", [8203]}
  , ent.E{"NegativeThinSpace", [8203]}
  , ent.E{"NegativeVeryThinSpace", [8203]}
  , ent.E{"NestedGreaterGreater", [8811]}
  , ent.E{"NestedLessLess", [8810]}
  , ent.E{"NewLine", [10]}
  , ent.E{"Nfr", [120081]}
  , ent.E{"NJcy", [1034]}
  , ent.E{"NoBreak", [8288]}
  , ent.E{"NonBreakingSpace", [160]}
  , ent.E{"Nopf", [8469]}
  , ent.E{"Not", [10988]}
  , ent.E{"NotCongruent", [8802]}
  , ent.E{"NotCupCap", [8813]}
  , ent.E{"NotDoubleVerticalBar", [8742]}
  , ent.E{"NotElement", [8713]}
  , ent.E{"NotEqual", [8800]}
  , ent.E{"NotEqualTilde", [8770, 824]}
  , ent.E{"NotExists", [8708]}
  , ent.E{"NotGreater", [8815]}
  , ent.E{"NotGreaterEqual", [8817]}
  , ent.E{"NotGreaterFullEqual", [8807, 824]}
  , ent.E{"NotGreaterGreater", [8811, 824]}
  , ent.E{"NotGreaterLess", [8825]}
  , ent.E{"NotGreaterSlantEqual", [10878, 824]}
  , ent.E{"NotGreaterTilde", [8821]}
  , ent.E{"NotHumpDownHump", [8782, 824]}
  , ent.E{"NotHumpEqual", [8783, 824]}
  , ent.E{"NotLeftTriangle", [8938]}
  , ent.E{"NotLeftTriangleBar", [10703, 824]}
  , ent.E{"NotLeftTriangleEqual", [8940]}
  , ent.E{"NotLess", [8814]}
  , ent.E{"NotLessEqual", [8816]}
  , ent.E{"NotLessGreater", [8824]}
  , ent.E{"NotLessLess", [8810, 824]}
  , ent.E{"NotLessSlantEqual", [10877, 824]}
  , ent.E{"NotLessTilde", [8820]}
  , ent.E{"NotNestedGreaterGreater", [10914, 824]}
  , ent.E{"NotNestedLessLess", [10913, 824]}
  , ent.E{"NotPrecedes", [8832]}
  , ent.E{"NotPrecedesEqual", [10927, 824]}
  , ent.E{"NotPrecedesSlantEqual", [8928]}
  , ent.E{"NotReverseElement", [8716]}
  , ent.E{"NotRightTriangle", [8939]}
  , ent.E{"NotRightTriangleBar", [10704, 824]}
  , ent.E{"NotRightTriangleEqual", [8941]}
  , ent.E{"NotSquareSubset", [8847, 824]}
  , ent.E{"NotSquareSubsetEqual", [8930]}
  , ent.E{"NotSquareSuperset", [8848, 824]}
  , ent.E{"NotSquareSupersetEqual", [8931]}
  , ent.E{"NotSubset", [8834, 8402]}
  , ent.E{"NotSubsetEqual", [8840]}
  , ent.E{"NotSucceeds", [8833]}
  , ent.E{"NotSucceedsEqual", [10928, 824]}
  , ent.E{"NotSucceedsSlantEqual", [8929]}
  , ent.E{"NotSucceedsTilde", [8831, 824]}
  , ent.E{"NotSuperset", [8835, 8402]}
  , ent.E{"NotSupersetEqual", [8841]}
  , ent.E{"NotTilde", [8769]}
  , ent.E{"NotTildeEqual", [8772]}
  , ent.E{"NotTildeFullEqual", [8775]}
  , ent.E{"NotTildeTilde", [8777]}
  , ent.E{"NotVerticalBar", [8740]}
  , ent.E{"Nscr", [119977]}
  , ent.E{"Ntilde", [209]}
  , ent.E{"Nu", [925]} ]

def ent.b.O() -> List<&2, ent.E>:
  [ ent.E{"Oacute", [211]}
  , ent.E{"Ocirc", [212]}
  , ent.E{"Ocy", [1054]}
  , ent.E{"Odblac", [336]}
  , ent.E{"OElig", [338]}
  , ent.E{"Ofr", [120082]}
  , ent.E{"Ograve", [210]}
  , ent.E{"Omacr", [332]}
  , ent.E{"Omega", [937]}
  , ent.E{"Omicron", [927]}
  , ent.E{"Oopf", [120134]}
  , ent.E{"OpenCurlyDoubleQuote", [8220]}
  , ent.E{"OpenCurlyQuote", [8216]}
  , ent.E{"Or", [10836]}
  , ent.E{"Oscr", [119978]}
  , ent.E{"Oslash", [216]}
  , ent.E{"Otilde", [213]}
  , ent.E{"Otimes", [10807]}
  , ent.E{"Ouml", [214]}
  , ent.E{"OverBar", [8254]}
  , ent.E{"OverBrace", [9182]}
  , ent.E{"OverBracket", [9140]}
  , ent.E{"OverParenthesis", [9180]} ]

def ent.b.P() -> List<&2, ent.E>:
  [ ent.E{"PartialD", [8706]}
  , ent.E{"Pcy", [1055]}
  , ent.E{"Pfr", [120083]}
  , ent.E{"Phi", [934]}
  , ent.E{"Pi", [928]}
  , ent.E{"PlusMinus", [177]}
  , ent.E{"Poincareplane", [8460]}
  , ent.E{"Popf", [8473]}
  , ent.E{"Pr", [10939]}
  , ent.E{"Precedes", [8826]}
  , ent.E{"PrecedesEqual", [10927]}
  , ent.E{"PrecedesSlantEqual", [8828]}
  , ent.E{"PrecedesTilde", [8830]}
  , ent.E{"Prime", [8243]}
  , ent.E{"Product", [8719]}
  , ent.E{"Proportion", [8759]}
  , ent.E{"Proportional", [8733]}
  , ent.E{"Pscr", [119979]}
  , ent.E{"Psi", [936]} ]

def ent.b.Q() -> List<&2, ent.E>:
  [ ent.E{"Qfr", [120084]}
  , ent.E{"Qopf", [8474]}
  , ent.E{"Qscr", [119980]}
  , ent.E{"QUOT", [34]} ]

def ent.b.R() -> List<&2, ent.E>:
  [ ent.E{"Racute", [340]}
  , ent.E{"Rang", [10219]}
  , ent.E{"Rarr", [8608]}
  , ent.E{"Rarrtl", [10518]}
  , ent.E{"RBarr", [10512]}
  , ent.E{"Rcaron", [344]}
  , ent.E{"Rcedil", [342]}
  , ent.E{"Rcy", [1056]}
  , ent.E{"Re", [8476]}
  , ent.E{"REG", [174]}
  , ent.E{"ReverseElement", [8715]}
  , ent.E{"ReverseEquilibrium", [8651]}
  , ent.E{"ReverseUpEquilibrium", [10607]}
  , ent.E{"Rfr", [8476]}
  , ent.E{"Rho", [929]}
  , ent.E{"RightAngleBracket", [10217]}
  , ent.E{"RightArrow", [8594]}
  , ent.E{"Rightarrow", [8658]}
  , ent.E{"RightArrowBar", [8677]}
  , ent.E{"RightArrowLeftArrow", [8644]}
  , ent.E{"RightCeiling", [8969]}
  , ent.E{"RightDoubleBracket", [10215]}
  , ent.E{"RightDownTeeVector", [10589]}
  , ent.E{"RightDownVector", [8642]}
  , ent.E{"RightDownVectorBar", [10581]}
  , ent.E{"RightFloor", [8971]}
  , ent.E{"RightTee", [8866]}
  , ent.E{"RightTeeArrow", [8614]}
  , ent.E{"RightTeeVector", [10587]}
  , ent.E{"RightTriangle", [8883]}
  , ent.E{"RightTriangleBar", [10704]}
  , ent.E{"RightTriangleEqual", [8885]}
  , ent.E{"RightUpDownVector", [10575]}
  , ent.E{"RightUpTeeVector", [10588]}
  , ent.E{"RightUpVector", [8638]}
  , ent.E{"RightUpVectorBar", [10580]}
  , ent.E{"RightVector", [8640]}
  , ent.E{"RightVectorBar", [10579]}
  , ent.E{"Ropf", [8477]}
  , ent.E{"RoundImplies", [10608]}
  , ent.E{"Rrightarrow", [8667]}
  , ent.E{"Rscr", [8475]}
  , ent.E{"Rsh", [8625]}
  , ent.E{"RuleDelayed", [10740]} ]

def ent.b.S() -> List<&2, ent.E>:
  [ ent.E{"Sacute", [346]}
  , ent.E{"Sc", [10940]}
  , ent.E{"Scaron", [352]}
  , ent.E{"Scedil", [350]}
  , ent.E{"Scirc", [348]}
  , ent.E{"Scy", [1057]}
  , ent.E{"Sfr", [120086]}
  , ent.E{"SHCHcy", [1065]}
  , ent.E{"SHcy", [1064]}
  , ent.E{"ShortDownArrow", [8595]}
  , ent.E{"ShortLeftArrow", [8592]}
  , ent.E{"ShortRightArrow", [8594]}
  , ent.E{"ShortUpArrow", [8593]}
  , ent.E{"Sigma", [931]}
  , ent.E{"SmallCircle", [8728]}
  , ent.E{"SOFTcy", [1068]}
  , ent.E{"Sopf", [120138]}
  , ent.E{"Sqrt", [8730]}
  , ent.E{"Square", [9633]}
  , ent.E{"SquareIntersection", [8851]}
  , ent.E{"SquareSubset", [8847]}
  , ent.E{"SquareSubsetEqual", [8849]}
  , ent.E{"SquareSuperset", [8848]}
  , ent.E{"SquareSupersetEqual", [8850]}
  , ent.E{"SquareUnion", [8852]}
  , ent.E{"Sscr", [119982]}
  , ent.E{"Star", [8902]}
  , ent.E{"Sub", [8912]}
  , ent.E{"Subset", [8912]}
  , ent.E{"SubsetEqual", [8838]}
  , ent.E{"Succeeds", [8827]}
  , ent.E{"SucceedsEqual", [10928]}
  , ent.E{"SucceedsSlantEqual", [8829]}
  , ent.E{"SucceedsTilde", [8831]}
  , ent.E{"SuchThat", [8715]}
  , ent.E{"Sum", [8721]}
  , ent.E{"Sup", [8913]}
  , ent.E{"Superset", [8835]}
  , ent.E{"SupersetEqual", [8839]}
  , ent.E{"Supset", [8913]} ]

def ent.b.T() -> List<&2, ent.E>:
  [ ent.E{"Tab", [9]}
  , ent.E{"Tau", [932]}
  , ent.E{"Tcaron", [356]}
  , ent.E{"Tcedil", [354]}
  , ent.E{"Tcy", [1058]}
  , ent.E{"Tfr", [120087]}
  , ent.E{"Therefore", [8756]}
  , ent.E{"Theta", [920]}
  , ent.E{"ThickSpace", [8287, 8202]}
  , ent.E{"ThinSpace", [8201]}
  , ent.E{"THORN", [222]}
  , ent.E{"Tilde", [8764]}
  , ent.E{"TildeEqual", [8771]}
  , ent.E{"TildeFullEqual", [8773]}
  , ent.E{"TildeTilde", [8776]}
  , ent.E{"Topf", [120139]}
  , ent.E{"TRADE", [8482]}
  , ent.E{"TripleDot", [8411]}
  , ent.E{"Tscr", [119983]}
  , ent.E{"TScy", [1062]}
  , ent.E{"TSHcy", [1035]}
  , ent.E{"Tstrok", [358]} ]

def ent.b.U() -> List<&2, ent.E>:
  [ ent.E{"Uacute", [218]}
  , ent.E{"Uarr", [8607]}
  , ent.E{"Uarrocir", [10569]}
  , ent.E{"Ubrcy", [1038]}
  , ent.E{"Ubreve", [364]}
  , ent.E{"Ucirc", [219]}
  , ent.E{"Ucy", [1059]}
  , ent.E{"Udblac", [368]}
  , ent.E{"Ufr", [120088]}
  , ent.E{"Ugrave", [217]}
  , ent.E{"Umacr", [362]}
  , ent.E{"UnderBar", [95]}
  , ent.E{"UnderBrace", [9183]}
  , ent.E{"UnderBracket", [9141]}
  , ent.E{"UnderParenthesis", [9181]}
  , ent.E{"Union", [8899]}
  , ent.E{"UnionPlus", [8846]}
  , ent.E{"Uogon", [370]}
  , ent.E{"Uopf", [120140]}
  , ent.E{"UpArrow", [8593]}
  , ent.E{"Uparrow", [8657]}
  , ent.E{"UpArrowBar", [10514]}
  , ent.E{"UpArrowDownArrow", [8645]}
  , ent.E{"UpDownArrow", [8597]}
  , ent.E{"Updownarrow", [8661]}
  , ent.E{"UpEquilibrium", [10606]}
  , ent.E{"UpperLeftArrow", [8598]}
  , ent.E{"UpperRightArrow", [8599]}
  , ent.E{"Upsi", [978]}
  , ent.E{"Upsilon", [933]}
  , ent.E{"UpTee", [8869]}
  , ent.E{"UpTeeArrow", [8613]}
  , ent.E{"Uring", [366]}
  , ent.E{"Uscr", [119984]}
  , ent.E{"Utilde", [360]}
  , ent.E{"Uuml", [220]} ]

def ent.b.V() -> List<&2, ent.E>:
  [ ent.E{"Vbar", [10987]}
  , ent.E{"Vcy", [1042]}
  , ent.E{"Vdash", [8873]}
  , ent.E{"VDash", [8875]}
  , ent.E{"Vdashl", [10982]}
  , ent.E{"Vee", [8897]}
  , ent.E{"Verbar", [8214]}
  , ent.E{"Vert", [8214]}
  , ent.E{"VerticalBar", [8739]}
  , ent.E{"VerticalLine", [124]}
  , ent.E{"VerticalSeparator", [10072]}
  , ent.E{"VerticalTilde", [8768]}
  , ent.E{"VeryThinSpace", [8202]}
  , ent.E{"Vfr", [120089]}
  , ent.E{"Vopf", [120141]}
  , ent.E{"Vscr", [119985]}
  , ent.E{"Vvdash", [8874]} ]

def ent.b.W() -> List<&2, ent.E>:
  [ ent.E{"Wcirc", [372]}
  , ent.E{"Wedge", [8896]}
  , ent.E{"Wfr", [120090]}
  , ent.E{"Wopf", [120142]}
  , ent.E{"Wscr", [119986]} ]

def ent.b.X() -> List<&2, ent.E>:
  [ ent.E{"Xfr", [120091]}
  , ent.E{"Xi", [926]}
  , ent.E{"Xopf", [120143]}
  , ent.E{"Xscr", [119987]} ]

def ent.b.Y() -> List<&2, ent.E>:
  [ ent.E{"Yacute", [221]}
  , ent.E{"YAcy", [1071]}
  , ent.E{"Ycirc", [374]}
  , ent.E{"Ycy", [1067]}
  , ent.E{"Yfr", [120092]}
  , ent.E{"YIcy", [1031]}
  , ent.E{"Yopf", [120144]}
  , ent.E{"Yscr", [119988]}
  , ent.E{"YUcy", [1070]}
  , ent.E{"Yuml", [376]} ]

def ent.b.Z() -> List<&2, ent.E>:
  [ ent.E{"Zacute", [377]}
  , ent.E{"Zcaron", [381]}
  , ent.E{"Zcy", [1047]}
  , ent.E{"Zdot", [379]}
  , ent.E{"ZeroWidthSpace", [8203]}
  , ent.E{"Zeta", [918]}
  , ent.E{"Zfr", [8488]}
  , ent.E{"ZHcy", [1046]}
  , ent.E{"Zopf", [8484]}
  , ent.E{"Zscr", [119989]} ]

def ent.b.a() -> List<&2, ent.E>:
  [ ent.E{"aacute", [225]}
  , ent.E{"abreve", [259]}
  , ent.E{"ac", [8766]}
  , ent.E{"acd", [8767]}
  , ent.E{"acE", [8766, 819]}
  , ent.E{"acirc", [226]}
  , ent.E{"acute", [180]}
  , ent.E{"acy", [1072]}
  , ent.E{"aelig", [230]}
  , ent.E{"af", [8289]}
  , ent.E{"afr", [120094]}
  , ent.E{"agrave", [224]}
  , ent.E{"alefsym", [8501]}
  , ent.E{"aleph", [8501]}
  , ent.E{"alpha", [945]}
  , ent.E{"amacr", [257]}
  , ent.E{"amalg", [10815]}
  , ent.E{"amp", [38]}
  , ent.E{"and", [8743]}
  , ent.E{"andand", [10837]}
  , ent.E{"andd", [10844]}
  , ent.E{"andslope", [10840]}
  , ent.E{"andv", [10842]}
  , ent.E{"ang", [8736]}
  , ent.E{"ange", [10660]}
  , ent.E{"angle", [8736]}
  , ent.E{"angmsd", [8737]}
  , ent.E{"angmsdaa", [10664]}
  , ent.E{"angmsdab", [10665]}
  , ent.E{"angmsdac", [10666]}
  , ent.E{"angmsdad", [10667]}
  , ent.E{"angmsdae", [10668]}
  , ent.E{"angmsdaf", [10669]}
  , ent.E{"angmsdag", [10670]}
  , ent.E{"angmsdah", [10671]}
  , ent.E{"angrt", [8735]}
  , ent.E{"angrtvb", [8894]}
  , ent.E{"angrtvbd", [10653]}
  , ent.E{"angsph", [8738]}
  , ent.E{"angst", [197]}
  , ent.E{"angzarr", [9084]}
  , ent.E{"aogon", [261]}
  , ent.E{"aopf", [120146]}
  , ent.E{"ap", [8776]}
  , ent.E{"apacir", [10863]}
  , ent.E{"ape", [8778]}
  , ent.E{"apE", [10864]}
  , ent.E{"apid", [8779]}
  , ent.E{"apos", [39]}
  , ent.E{"approx", [8776]}
  , ent.E{"approxeq", [8778]}
  , ent.E{"aring", [229]}
  , ent.E{"ascr", [119990]}
  , ent.E{"ast", [42]}
  , ent.E{"asymp", [8776]}
  , ent.E{"asympeq", [8781]}
  , ent.E{"atilde", [227]}
  , ent.E{"auml", [228]}
  , ent.E{"awconint", [8755]}
  , ent.E{"awint", [10769]} ]

def ent.b.b() -> List<&2, ent.E>:
  [ ent.E{"backcong", [8780]}
  , ent.E{"backepsilon", [1014]}
  , ent.E{"backprime", [8245]}
  , ent.E{"backsim", [8765]}
  , ent.E{"backsimeq", [8909]}
  , ent.E{"barvee", [8893]}
  , ent.E{"barwed", [8965]}
  , ent.E{"barwedge", [8965]}
  , ent.E{"bbrk", [9141]}
  , ent.E{"bbrktbrk", [9142]}
  , ent.E{"bcong", [8780]}
  , ent.E{"bcy", [1073]}
  , ent.E{"bdquo", [8222]}
  , ent.E{"becaus", [8757]}
  , ent.E{"because", [8757]}
  , ent.E{"bemptyv", [10672]}
  , ent.E{"bepsi", [1014]}
  , ent.E{"bernou", [8492]}
  , ent.E{"beta", [946]}
  , ent.E{"beth", [8502]}
  , ent.E{"between", [8812]}
  , ent.E{"bfr", [120095]}
  , ent.E{"bigcap", [8898]}
  , ent.E{"bigcirc", [9711]}
  , ent.E{"bigcup", [8899]}
  , ent.E{"bigodot", [10752]}
  , ent.E{"bigoplus", [10753]}
  , ent.E{"bigotimes", [10754]}
  , ent.E{"bigsqcup", [10758]}
  , ent.E{"bigstar", [9733]}
  , ent.E{"bigtriangledown", [9661]}
  , ent.E{"bigtriangleup", [9651]}
  , ent.E{"biguplus", [10756]}
  , ent.E{"bigvee", [8897]}
  , ent.E{"bigwedge", [8896]}
  , ent.E{"bkarow", [10509]}
  , ent.E{"blacklozenge", [10731]}
  , ent.E{"blacksquare", [9642]}
  , ent.E{"blacktriangle", [9652]}
  , ent.E{"blacktriangledown", [9662]}
  , ent.E{"blacktriangleleft", [9666]}
  , ent.E{"blacktriangleright", [9656]}
  , ent.E{"blank", [9251]}
  , ent.E{"blk12", [9618]}
  , ent.E{"blk14", [9617]}
  , ent.E{"blk34", [9619]}
  , ent.E{"block", [9608]}
  , ent.E{"bne", [61, 8421]}
  , ent.E{"bnequiv", [8801, 8421]}
  , ent.E{"bnot", [8976]}
  , ent.E{"bNot", [10989]}
  , ent.E{"bopf", [120147]}
  , ent.E{"bot", [8869]}
  , ent.E{"bottom", [8869]}
  , ent.E{"bowtie", [8904]}
  , ent.E{"boxbox", [10697]}
  , ent.E{"boxdl", [9488]}
  , ent.E{"boxdL", [9557]}
  , ent.E{"boxDl", [9558]}
  , ent.E{"boxDL", [9559]}
  , ent.E{"boxdr", [9484]}
  , ent.E{"boxdR", [9554]}
  , ent.E{"boxDr", [9555]}
  , ent.E{"boxDR", [9556]}
  , ent.E{"boxh", [9472]}
  , ent.E{"boxH", [9552]}
  , ent.E{"boxhd", [9516]}
  , ent.E{"boxHd", [9572]}
  , ent.E{"boxhD", [9573]}
  , ent.E{"boxHD", [9574]}
  , ent.E{"boxhu", [9524]}
  , ent.E{"boxHu", [9575]}
  , ent.E{"boxhU", [9576]}
  , ent.E{"boxHU", [9577]}
  , ent.E{"boxminus", [8863]}
  , ent.E{"boxplus", [8862]}
  , ent.E{"boxtimes", [8864]}
  , ent.E{"boxul", [9496]}
  , ent.E{"boxuL", [9563]}
  , ent.E{"boxUl", [9564]}
  , ent.E{"boxUL", [9565]}
  , ent.E{"boxur", [9492]}
  , ent.E{"boxuR", [9560]}
  , ent.E{"boxUr", [9561]}
  , ent.E{"boxUR", [9562]}
  , ent.E{"boxv", [9474]}
  , ent.E{"boxV", [9553]}
  , ent.E{"boxvh", [9532]}
  , ent.E{"boxvH", [9578]}
  , ent.E{"boxVh", [9579]}
  , ent.E{"boxVH", [9580]}
  , ent.E{"boxvl", [9508]}
  , ent.E{"boxvL", [9569]}
  , ent.E{"boxVl", [9570]}
  , ent.E{"boxVL", [9571]}
  , ent.E{"boxvr", [9500]}
  , ent.E{"boxvR", [9566]}
  , ent.E{"boxVr", [9567]}
  , ent.E{"boxVR", [9568]}
  , ent.E{"bprime", [8245]}
  , ent.E{"breve", [728]}
  , ent.E{"brvbar", [166]}
  , ent.E{"bscr", [119991]}
  , ent.E{"bsemi", [8271]}
  , ent.E{"bsim", [8765]}
  , ent.E{"bsime", [8909]}
  , ent.E{"bsol", [92]}
  , ent.E{"bsolb", [10693]}
  , ent.E{"bsolhsub", [10184]}
  , ent.E{"bull", [8226]}
  , ent.E{"bullet", [8226]}
  , ent.E{"bump", [8782]}
  , ent.E{"bumpe", [8783]}
  , ent.E{"bumpE", [10926]}
  , ent.E{"bumpeq", [8783]} ]

def ent.b.c() -> List<&2, ent.E>:
  [ ent.E{"cacute", [263]}
  , ent.E{"cap", [8745]}
  , ent.E{"capand", [10820]}
  , ent.E{"capbrcup", [10825]}
  , ent.E{"capcap", [10827]}
  , ent.E{"capcup", [10823]}
  , ent.E{"capdot", [10816]}
  , ent.E{"caps", [8745, 65024]}
  , ent.E{"caret", [8257]}
  , ent.E{"caron", [711]}
  , ent.E{"ccaps", [10829]}
  , ent.E{"ccaron", [269]}
  , ent.E{"ccedil", [231]}
  , ent.E{"ccirc", [265]}
  , ent.E{"ccups", [10828]}
  , ent.E{"ccupssm", [10832]}
  , ent.E{"cdot", [267]}
  , ent.E{"cedil", [184]}
  , ent.E{"cemptyv", [10674]}
  , ent.E{"cent", [162]}
  , ent.E{"centerdot", [183]}
  , ent.E{"cfr", [120096]}
  , ent.E{"chcy", [1095]}
  , ent.E{"check", [10003]}
  , ent.E{"checkmark", [10003]}
  , ent.E{"chi", [967]}
  , ent.E{"cir", [9675]}
  , ent.E{"circ", [710]}
  , ent.E{"circeq", [8791]}
  , ent.E{"circlearrowleft", [8634]}
  , ent.E{"circlearrowright", [8635]}
  , ent.E{"circledast", [8859]}
  , ent.E{"circledcirc", [8858]}
  , ent.E{"circleddash", [8861]}
  , ent.E{"circledR", [174]}
  , ent.E{"circledS", [9416]}
  , ent.E{"cire", [8791]}
  , ent.E{"cirE", [10691]}
  , ent.E{"cirfnint", [10768]}
  , ent.E{"cirmid", [10991]}
  , ent.E{"cirscir", [10690]}
  , ent.E{"clubs", [9827]}
  , ent.E{"clubsuit", [9827]}
  , ent.E{"colon", [58]}
  , ent.E{"colone", [8788]}
  , ent.E{"coloneq", [8788]}
  , ent.E{"comma", [44]}
  , ent.E{"commat", [64]}
  , ent.E{"comp", [8705]}
  , ent.E{"compfn", [8728]}
  , ent.E{"complement", [8705]}
  , ent.E{"complexes", [8450]}
  , ent.E{"cong", [8773]}
  , ent.E{"congdot", [10861]}
  , ent.E{"conint", [8750]}
  , ent.E{"copf", [120148]}
  , ent.E{"coprod", [8720]}
  , ent.E{"copy", [169]}
  , ent.E{"copysr", [8471]}
  , ent.E{"crarr", [8629]}
  , ent.E{"cross", [10007]}
  , ent.E{"cscr", [119992]}
  , ent.E{"csub", [10959]}
  , ent.E{"csube", [10961]}
  , ent.E{"csup", [10960]}
  , ent.E{"csupe", [10962]}
  , ent.E{"ctdot", [8943]}
  , ent.E{"cudarrl", [10552]}
  , ent.E{"cudarrr", [10549]}
  , ent.E{"cuepr", [8926]}
  , ent.E{"cuesc", [8927]}
  , ent.E{"cularr", [8630]}
  , ent.E{"cularrp", [10557]}
  , ent.E{"cup", [8746]}
  , ent.E{"cupbrcap", [10824]}
  , ent.E{"cupcap", [10822]}
  , ent.E{"cupcup", [10826]}
  , ent.E{"cupdot", [8845]}
  , ent.E{"cupor", [10821]}
  , ent.E{"cups", [8746, 65024]}
  , ent.E{"curarr", [8631]}
  , ent.E{"curarrm", [10556]}
  , ent.E{"curlyeqprec", [8926]}
  , ent.E{"curlyeqsucc", [8927]}
  , ent.E{"curlyvee", [8910]}
  , ent.E{"curlywedge", [8911]}
  , ent.E{"curren", [164]}
  , ent.E{"curvearrowleft", [8630]}
  , ent.E{"curvearrowright", [8631]}
  , ent.E{"cuvee", [8910]}
  , ent.E{"cuwed", [8911]}
  , ent.E{"cwconint", [8754]}
  , ent.E{"cwint", [8753]}
  , ent.E{"cylcty", [9005]} ]

def ent.b.d() -> List<&2, ent.E>:
  [ ent.E{"dagger", [8224]}
  , ent.E{"daleth", [8504]}
  , ent.E{"darr", [8595]}
  , ent.E{"dArr", [8659]}
  , ent.E{"dash", [8208]}
  , ent.E{"dashv", [8867]}
  , ent.E{"dbkarow", [10511]}
  , ent.E{"dblac", [733]}
  , ent.E{"dcaron", [271]}
  , ent.E{"dcy", [1076]}
  , ent.E{"dd", [8518]}
  , ent.E{"ddagger", [8225]}
  , ent.E{"ddarr", [8650]}
  , ent.E{"ddotseq", [10871]}
  , ent.E{"deg", [176]}
  , ent.E{"delta", [948]}
  , ent.E{"demptyv", [10673]}
  , ent.E{"dfisht", [10623]}
  , ent.E{"dfr", [120097]}
  , ent.E{"dHar", [10597]}
  , ent.E{"dharl", [8643]}
  , ent.E{"dharr", [8642]}
  , ent.E{"diam", [8900]}
  , ent.E{"diamond", [8900]}
  , ent.E{"diamondsuit", [9830]}
  , ent.E{"diams", [9830]}
  , ent.E{"die", [168]}
  , ent.E{"digamma", [989]}
  , ent.E{"disin", [8946]}
  , ent.E{"div", [247]}
  , ent.E{"divide", [247]}
  , ent.E{"divideontimes", [8903]}
  , ent.E{"divonx", [8903]}
  , ent.E{"djcy", [1106]}
  , ent.E{"dlcorn", [8990]}
  , ent.E{"dlcrop", [8973]}
  , ent.E{"dollar", [36]}
  , ent.E{"dopf", [120149]}
  , ent.E{"dot", [729]}
  , ent.E{"doteq", [8784]}
  , ent.E{"doteqdot", [8785]}
  , ent.E{"dotminus", [8760]}
  , ent.E{"dotplus", [8724]}
  , ent.E{"dotsquare", [8865]}
  , ent.E{"doublebarwedge", [8966]}
  , ent.E{"downarrow", [8595]}
  , ent.E{"downdownarrows", [8650]}
  , ent.E{"downharpoonleft", [8643]}
  , ent.E{"downharpoonright", [8642]}
  , ent.E{"drbkarow", [10512]}
  , ent.E{"drcorn", [8991]}
  , ent.E{"drcrop", [8972]}
  , ent.E{"dscr", [119993]}
  , ent.E{"dscy", [1109]}
  , ent.E{"dsol", [10742]}
  , ent.E{"dstrok", [273]}
  , ent.E{"dtdot", [8945]}
  , ent.E{"dtri", [9663]}
  , ent.E{"dtrif", [9662]}
  , ent.E{"duarr", [8693]}
  , ent.E{"duhar", [10607]}
  , ent.E{"dwangle", [10662]}
  , ent.E{"dzcy", [1119]}
  , ent.E{"dzigrarr", [10239]} ]

def ent.b.e() -> List<&2, ent.E>:
  [ ent.E{"eacute", [233]}
  , ent.E{"easter", [10862]}
  , ent.E{"ecaron", [283]}
  , ent.E{"ecir", [8790]}
  , ent.E{"ecirc", [234]}
  , ent.E{"ecolon", [8789]}
  , ent.E{"ecy", [1101]}
  , ent.E{"eDDot", [10871]}
  , ent.E{"edot", [279]}
  , ent.E{"eDot", [8785]}
  , ent.E{"ee", [8519]}
  , ent.E{"efDot", [8786]}
  , ent.E{"efr", [120098]}
  , ent.E{"eg", [10906]}
  , ent.E{"egrave", [232]}
  , ent.E{"egs", [10902]}
  , ent.E{"egsdot", [10904]}
  , ent.E{"el", [10905]}
  , ent.E{"elinters", [9191]}
  , ent.E{"ell", [8467]}
  , ent.E{"els", [10901]}
  , ent.E{"elsdot", [10903]}
  , ent.E{"emacr", [275]}
  , ent.E{"empty", [8709]}
  , ent.E{"emptyset", [8709]}
  , ent.E{"emptyv", [8709]}
  , ent.E{"emsp13", [8196]}
  , ent.E{"emsp14", [8197]}
  , ent.E{"emsp", [8195]}
  , ent.E{"eng", [331]}
  , ent.E{"ensp", [8194]}
  , ent.E{"eogon", [281]}
  , ent.E{"eopf", [120150]}
  , ent.E{"epar", [8917]}
  , ent.E{"eparsl", [10723]}
  , ent.E{"eplus", [10865]}
  , ent.E{"epsi", [949]}
  , ent.E{"epsilon", [949]}
  , ent.E{"epsiv", [1013]}
  , ent.E{"eqcirc", [8790]}
  , ent.E{"eqcolon", [8789]}
  , ent.E{"eqsim", [8770]}
  , ent.E{"eqslantgtr", [10902]}
  , ent.E{"eqslantless", [10901]}
  , ent.E{"equals", [61]}
  , ent.E{"equest", [8799]}
  , ent.E{"equiv", [8801]}
  , ent.E{"equivDD", [10872]}
  , ent.E{"eqvparsl", [10725]}
  , ent.E{"erarr", [10609]}
  , ent.E{"erDot", [8787]}
  , ent.E{"escr", [8495]}
  , ent.E{"esdot", [8784]}
  , ent.E{"esim", [8770]}
  , ent.E{"eta", [951]}
  , ent.E{"eth", [240]}
  , ent.E{"euml", [235]}
  , ent.E{"euro", [8364]}
  , ent.E{"excl", [33]}
  , ent.E{"exist", [8707]}
  , ent.E{"expectation", [8496]}
  , ent.E{"exponentiale", [8519]} ]

def ent.b.f() -> List<&2, ent.E>:
  [ ent.E{"fallingdotseq", [8786]}
  , ent.E{"fcy", [1092]}
  , ent.E{"female", [9792]}
  , ent.E{"ffilig", [64259]}
  , ent.E{"fflig", [64256]}
  , ent.E{"ffllig", [64260]}
  , ent.E{"ffr", [120099]}
  , ent.E{"filig", [64257]}
  , ent.E{"fjlig", [102, 106]}
  , ent.E{"flat", [9837]}
  , ent.E{"fllig", [64258]}
  , ent.E{"fltns", [9649]}
  , ent.E{"fnof", [402]}
  , ent.E{"fopf", [120151]}
  , ent.E{"forall", [8704]}
  , ent.E{"fork", [8916]}
  , ent.E{"forkv", [10969]}
  , ent.E{"fpartint", [10765]}
  , ent.E{"frac12", [189]}
  , ent.E{"frac13", [8531]}
  , ent.E{"frac14", [188]}
  , ent.E{"frac15", [8533]}
  , ent.E{"frac16", [8537]}
  , ent.E{"frac18", [8539]}
  , ent.E{"frac23", [8532]}
  , ent.E{"frac25", [8534]}
  , ent.E{"frac34", [190]}
  , ent.E{"frac35", [8535]}
  , ent.E{"frac38", [8540]}
  , ent.E{"frac45", [8536]}
  , ent.E{"frac56", [8538]}
  , ent.E{"frac58", [8541]}
  , ent.E{"frac78", [8542]}
  , ent.E{"frasl", [8260]}
  , ent.E{"frown", [8994]}
  , ent.E{"fscr", [119995]} ]

def ent.b.g() -> List<&2, ent.E>:
  [ ent.E{"gacute", [501]}
  , ent.E{"gamma", [947]}
  , ent.E{"gammad", [989]}
  , ent.E{"gap", [10886]}
  , ent.E{"gbreve", [287]}
  , ent.E{"gcirc", [285]}
  , ent.E{"gcy", [1075]}
  , ent.E{"gdot", [289]}
  , ent.E{"ge", [8805]}
  , ent.E{"gE", [8807]}
  , ent.E{"gel", [8923]}
  , ent.E{"gEl", [10892]}
  , ent.E{"geq", [8805]}
  , ent.E{"geqq", [8807]}
  , ent.E{"geqslant", [10878]}
  , ent.E{"ges", [10878]}
  , ent.E{"gescc", [10921]}
  , ent.E{"gesdot", [10880]}
  , ent.E{"gesdoto", [10882]}
  , ent.E{"gesdotol", [10884]}
  , ent.E{"gesl", [8923, 65024]}
  , ent.E{"gesles", [10900]}
  , ent.E{"gfr", [120100]}
  , ent.E{"gg", [8811]}
  , ent.E{"ggg", [8921]}
  , ent.E{"gimel", [8503]}
  , ent.E{"gjcy", [1107]}
  , ent.E{"gl", [8823]}
  , ent.E{"gla", [10917]}
  , ent.E{"glE", [10898]}
  , ent.E{"glj", [10916]}
  , ent.E{"gnap", [10890]}
  , ent.E{"gnapprox", [10890]}
  , ent.E{"gnE", [8809]}
  , ent.E{"gne", [10888]}
  , ent.E{"gneq", [10888]}
  , ent.E{"gneqq", [8809]}
  , ent.E{"gnsim", [8935]}
  , ent.E{"gopf", [120152]}
  , ent.E{"grave", [96]}
  , ent.E{"gscr", [8458]}
  , ent.E{"gsim", [8819]}
  , ent.E{"gsime", [10894]}
  , ent.E{"gsiml", [10896]}
  , ent.E{"gt", [62]}
  , ent.E{"gtcc", [10919]}
  , ent.E{"gtcir", [10874]}
  , ent.E{"gtdot", [8919]}
  , ent.E{"gtlPar", [10645]}
  , ent.E{"gtquest", [10876]}
  , ent.E{"gtrapprox", [10886]}
  , ent.E{"gtrarr", [10616]}
  , ent.E{"gtrdot", [8919]}
  , ent.E{"gtreqless", [8923]}
  , ent.E{"gtreqqless", [10892]}
  , ent.E{"gtrless", [8823]}
  , ent.E{"gtrsim", [8819]}
  , ent.E{"gvertneqq", [8809, 65024]}
  , ent.E{"gvnE", [8809, 65024]} ]

def ent.b.h() -> List<&2, ent.E>:
  [ ent.E{"hairsp", [8202]}
  , ent.E{"half", [189]}
  , ent.E{"hamilt", [8459]}
  , ent.E{"hardcy", [1098]}
  , ent.E{"harr", [8596]}
  , ent.E{"hArr", [8660]}
  , ent.E{"harrcir", [10568]}
  , ent.E{"harrw", [8621]}
  , ent.E{"hbar", [8463]}
  , ent.E{"hcirc", [293]}
  , ent.E{"hearts", [9829]}
  , ent.E{"heartsuit", [9829]}
  , ent.E{"hellip", [8230]}
  , ent.E{"hercon", [8889]}
  , ent.E{"hfr", [120101]}
  , ent.E{"hksearow", [10533]}
  , ent.E{"hkswarow", [10534]}
  , ent.E{"hoarr", [8703]}
  , ent.E{"homtht", [8763]}
  , ent.E{"hookleftarrow", [8617]}
  , ent.E{"hookrightarrow", [8618]}
  , ent.E{"hopf", [120153]}
  , ent.E{"horbar", [8213]}
  , ent.E{"hscr", [119997]}
  , ent.E{"hslash", [8463]}
  , ent.E{"hstrok", [295]}
  , ent.E{"hybull", [8259]}
  , ent.E{"hyphen", [8208]} ]

def ent.b.i() -> List<&2, ent.E>:
  [ ent.E{"iacute", [237]}
  , ent.E{"ic", [8291]}
  , ent.E{"icirc", [238]}
  , ent.E{"icy", [1080]}
  , ent.E{"iecy", [1077]}
  , ent.E{"iexcl", [161]}
  , ent.E{"iff", [8660]}
  , ent.E{"ifr", [120102]}
  , ent.E{"igrave", [236]}
  , ent.E{"ii", [8520]}
  , ent.E{"iiiint", [10764]}
  , ent.E{"iiint", [8749]}
  , ent.E{"iinfin", [10716]}
  , ent.E{"iiota", [8489]}
  , ent.E{"ijlig", [307]}
  , ent.E{"imacr", [299]}
  , ent.E{"image", [8465]}
  , ent.E{"imagline", [8464]}
  , ent.E{"imagpart", [8465]}
  , ent.E{"imath", [305]}
  , ent.E{"imof", [8887]}
  , ent.E{"imped", [437]}
  , ent.E{"in", [8712]}
  , ent.E{"incare", [8453]}
  , ent.E{"infin", [8734]}
  , ent.E{"infintie", [10717]}
  , ent.E{"inodot", [305]}
  , ent.E{"int", [8747]}
  , ent.E{"intcal", [8890]}
  , ent.E{"integers", [8484]}
  , ent.E{"intercal", [8890]}
  , ent.E{"intlarhk", [10775]}
  , ent.E{"intprod", [10812]}
  , ent.E{"iocy", [1105]}
  , ent.E{"iogon", [303]}
  , ent.E{"iopf", [120154]}
  , ent.E{"iota", [953]}
  , ent.E{"iprod", [10812]}
  , ent.E{"iquest", [191]}
  , ent.E{"iscr", [119998]}
  , ent.E{"isin", [8712]}
  , ent.E{"isindot", [8949]}
  , ent.E{"isinE", [8953]}
  , ent.E{"isins", [8948]}
  , ent.E{"isinsv", [8947]}
  , ent.E{"isinv", [8712]}
  , ent.E{"it", [8290]}
  , ent.E{"itilde", [297]}
  , ent.E{"iukcy", [1110]}
  , ent.E{"iuml", [239]} ]

def ent.b.j() -> List<&2, ent.E>:
  [ ent.E{"jcirc", [309]}
  , ent.E{"jcy", [1081]}
  , ent.E{"jfr", [120103]}
  , ent.E{"jmath", [567]}
  , ent.E{"jopf", [120155]}
  , ent.E{"jscr", [119999]}
  , ent.E{"jsercy", [1112]}
  , ent.E{"jukcy", [1108]} ]

def ent.b.k() -> List<&2, ent.E>:
  [ ent.E{"kappa", [954]}
  , ent.E{"kappav", [1008]}
  , ent.E{"kcedil", [311]}
  , ent.E{"kcy", [1082]}
  , ent.E{"kfr", [120104]}
  , ent.E{"kgreen", [312]}
  , ent.E{"khcy", [1093]}
  , ent.E{"kjcy", [1116]}
  , ent.E{"kopf", [120156]}
  , ent.E{"kscr", [120000]} ]

def ent.b.l() -> List<&2, ent.E>:
  [ ent.E{"lAarr", [8666]}
  , ent.E{"lacute", [314]}
  , ent.E{"laemptyv", [10676]}
  , ent.E{"lagran", [8466]}
  , ent.E{"lambda", [955]}
  , ent.E{"lang", [10216]}
  , ent.E{"langd", [10641]}
  , ent.E{"langle", [10216]}
  , ent.E{"lap", [10885]}
  , ent.E{"laquo", [171]}
  , ent.E{"larr", [8592]}
  , ent.E{"lArr", [8656]}
  , ent.E{"larrb", [8676]}
  , ent.E{"larrbfs", [10527]}
  , ent.E{"larrfs", [10525]}
  , ent.E{"larrhk", [8617]}
  , ent.E{"larrlp", [8619]}
  , ent.E{"larrpl", [10553]}
  , ent.E{"larrsim", [10611]}
  , ent.E{"larrtl", [8610]}
  , ent.E{"lat", [10923]}
  , ent.E{"latail", [10521]}
  , ent.E{"lAtail", [10523]}
  , ent.E{"late", [10925]}
  , ent.E{"lates", [10925, 65024]}
  , ent.E{"lbarr", [10508]}
  , ent.E{"lBarr", [10510]}
  , ent.E{"lbbrk", [10098]}
  , ent.E{"lbrace", [123]}
  , ent.E{"lbrack", [91]}
  , ent.E{"lbrke", [10635]}
  , ent.E{"lbrksld", [10639]}
  , ent.E{"lbrkslu", [10637]}
  , ent.E{"lcaron", [318]}
  , ent.E{"lcedil", [316]}
  , ent.E{"lceil", [8968]}
  , ent.E{"lcub", [123]}
  , ent.E{"lcy", [1083]}
  , ent.E{"ldca", [10550]}
  , ent.E{"ldquo", [8220]}
  , ent.E{"ldquor", [8222]}
  , ent.E{"ldrdhar", [10599]}
  , ent.E{"ldrushar", [10571]}
  , ent.E{"ldsh", [8626]}
  , ent.E{"le", [8804]}
  , ent.E{"lE", [8806]}
  , ent.E{"leftarrow", [8592]}
  , ent.E{"leftarrowtail", [8610]}
  , ent.E{"leftharpoondown", [8637]}
  , ent.E{"leftharpoonup", [8636]}
  , ent.E{"leftleftarrows", [8647]}
  , ent.E{"leftrightarrow", [8596]}
  , ent.E{"leftrightarrows", [8646]}
  , ent.E{"leftrightharpoons", [8651]}
  , ent.E{"leftrightsquigarrow", [8621]}
  , ent.E{"leftthreetimes", [8907]}
  , ent.E{"leg", [8922]}
  , ent.E{"lEg", [10891]}
  , ent.E{"leq", [8804]}
  , ent.E{"leqq", [8806]}
  , ent.E{"leqslant", [10877]}
  , ent.E{"les", [10877]}
  , ent.E{"lescc", [10920]}
  , ent.E{"lesdot", [10879]}
  , ent.E{"lesdoto", [10881]}
  , ent.E{"lesdotor", [10883]}
  , ent.E{"lesg", [8922, 65024]}
  , ent.E{"lesges", [10899]}
  , ent.E{"lessapprox", [10885]}
  , ent.E{"lessdot", [8918]}
  , ent.E{"lesseqgtr", [8922]}
  , ent.E{"lesseqqgtr", [10891]}
  , ent.E{"lessgtr", [8822]}
  , ent.E{"lesssim", [8818]}
  , ent.E{"lfisht", [10620]}
  , ent.E{"lfloor", [8970]}
  , ent.E{"lfr", [120105]}
  , ent.E{"lg", [8822]}
  , ent.E{"lgE", [10897]}
  , ent.E{"lHar", [10594]}
  , ent.E{"lhard", [8637]}
  , ent.E{"lharu", [8636]}
  , ent.E{"lharul", [10602]}
  , ent.E{"lhblk", [9604]}
  , ent.E{"ljcy", [1113]}
  , ent.E{"ll", [8810]}
  , ent.E{"llarr", [8647]}
  , ent.E{"llcorner", [8990]}
  , ent.E{"llhard", [10603]}
  , ent.E{"lltri", [9722]}
  , ent.E{"lmidot", [320]}
  , ent.E{"lmoust", [9136]}
  , ent.E{"lmoustache", [9136]}
  , ent.E{"lnap", [10889]}
  , ent.E{"lnapprox", [10889]}
  , ent.E{"lnE", [8808]}
  , ent.E{"lne", [10887]}
  , ent.E{"lneq", [10887]}
  , ent.E{"lneqq", [8808]}
  , ent.E{"lnsim", [8934]}
  , ent.E{"loang", [10220]}
  , ent.E{"loarr", [8701]}
  , ent.E{"lobrk", [10214]}
  , ent.E{"longleftarrow", [10229]}
  , ent.E{"longleftrightarrow", [10231]}
  , ent.E{"longmapsto", [10236]}
  , ent.E{"longrightarrow", [10230]}
  , ent.E{"looparrowleft", [8619]}
  , ent.E{"looparrowright", [8620]}
  , ent.E{"lopar", [10629]}
  , ent.E{"lopf", [120157]}
  , ent.E{"loplus", [10797]}
  , ent.E{"lotimes", [10804]}
  , ent.E{"lowast", [8727]}
  , ent.E{"lowbar", [95]}
  , ent.E{"loz", [9674]}
  , ent.E{"lozenge", [9674]}
  , ent.E{"lozf", [10731]}
  , ent.E{"lpar", [40]}
  , ent.E{"lparlt", [10643]}
  , ent.E{"lrarr", [8646]}
  , ent.E{"lrcorner", [8991]}
  , ent.E{"lrhar", [8651]}
  , ent.E{"lrhard", [10605]}
  , ent.E{"lrm", [8206]}
  , ent.E{"lrtri", [8895]}
  , ent.E{"lsaquo", [8249]}
  , ent.E{"lscr", [120001]}
  , ent.E{"lsh", [8624]}
  , ent.E{"lsim", [8818]}
  , ent.E{"lsime", [10893]}
  , ent.E{"lsimg", [10895]}
  , ent.E{"lsqb", [91]}
  , ent.E{"lsquo", [8216]}
  , ent.E{"lsquor", [8218]}
  , ent.E{"lstrok", [322]}
  , ent.E{"lt", [60]}
  , ent.E{"ltcc", [10918]}
  , ent.E{"ltcir", [10873]}
  , ent.E{"ltdot", [8918]}
  , ent.E{"lthree", [8907]}
  , ent.E{"ltimes", [8905]}
  , ent.E{"ltlarr", [10614]}
  , ent.E{"ltquest", [10875]}
  , ent.E{"ltri", [9667]}
  , ent.E{"ltrie", [8884]}
  , ent.E{"ltrif", [9666]}
  , ent.E{"ltrPar", [10646]}
  , ent.E{"lurdshar", [10570]}
  , ent.E{"luruhar", [10598]}
  , ent.E{"lvertneqq", [8808, 65024]}
  , ent.E{"lvnE", [8808, 65024]} ]

def ent.b.m() -> List<&2, ent.E>:
  [ ent.E{"macr", [175]}
  , ent.E{"male", [9794]}
  , ent.E{"malt", [10016]}
  , ent.E{"maltese", [10016]}
  , ent.E{"map", [8614]}
  , ent.E{"mapsto", [8614]}
  , ent.E{"mapstodown", [8615]}
  , ent.E{"mapstoleft", [8612]}
  , ent.E{"mapstoup", [8613]}
  , ent.E{"marker", [9646]}
  , ent.E{"mcomma", [10793]}
  , ent.E{"mcy", [1084]}
  , ent.E{"mdash", [8212]}
  , ent.E{"mDDot", [8762]}
  , ent.E{"measuredangle", [8737]}
  , ent.E{"mfr", [120106]}
  , ent.E{"mho", [8487]}
  , ent.E{"micro", [181]}
  , ent.E{"mid", [8739]}
  , ent.E{"midast", [42]}
  , ent.E{"midcir", [10992]}
  , ent.E{"middot", [183]}
  , ent.E{"minus", [8722]}
  , ent.E{"minusb", [8863]}
  , ent.E{"minusd", [8760]}
  , ent.E{"minusdu", [10794]}
  , ent.E{"mlcp", [10971]}
  , ent.E{"mldr", [8230]}
  , ent.E{"mnplus", [8723]}
  , ent.E{"models", [8871]}
  , ent.E{"mopf", [120158]}
  , ent.E{"mp", [8723]}
  , ent.E{"mscr", [120002]}
  , ent.E{"mstpos", [8766]}
  , ent.E{"mu", [956]}
  , ent.E{"multimap", [8888]}
  , ent.E{"mumap", [8888]} ]

def ent.b.n() -> List<&2, ent.E>:
  [ ent.E{"nabla", [8711]}
  , ent.E{"nacute", [324]}
  , ent.E{"nang", [8736, 8402]}
  , ent.E{"nap", [8777]}
  , ent.E{"napE", [10864, 824]}
  , ent.E{"napid", [8779, 824]}
  , ent.E{"napos", [329]}
  , ent.E{"napprox", [8777]}
  , ent.E{"natur", [9838]}
  , ent.E{"natural", [9838]}
  , ent.E{"naturals", [8469]}
  , ent.E{"nbsp", [160]}
  , ent.E{"nbump", [8782, 824]}
  , ent.E{"nbumpe", [8783, 824]}
  , ent.E{"ncap", [10819]}
  , ent.E{"ncaron", [328]}
  , ent.E{"ncedil", [326]}
  , ent.E{"ncong", [8775]}
  , ent.E{"ncongdot", [10861, 824]}
  , ent.E{"ncup", [10818]}
  , ent.E{"ncy", [1085]}
  , ent.E{"ndash", [8211]}
  , ent.E{"ne", [8800]}
  , ent.E{"nearhk", [10532]}
  , ent.E{"nearr", [8599]}
  , ent.E{"neArr", [8663]}
  , ent.E{"nearrow", [8599]}
  , ent.E{"nedot", [8784, 824]}
  , ent.E{"nequiv", [8802]}
  , ent.E{"nesear", [10536]}
  , ent.E{"nesim", [8770, 824]}
  , ent.E{"nexist", [8708]}
  , ent.E{"nexists", [8708]}
  , ent.E{"nfr", [120107]}
  , ent.E{"ngE", [8807, 824]}
  , ent.E{"nge", [8817]}
  , ent.E{"ngeq", [8817]}
  , ent.E{"ngeqq", [8807, 824]}
  , ent.E{"ngeqslant", [10878, 824]}
  , ent.E{"nges", [10878, 824]}
  , ent.E{"nGg", [8921, 824]}
  , ent.E{"ngsim", [8821]}
  , ent.E{"nGt", [8811, 8402]}
  , ent.E{"ngt", [8815]}
  , ent.E{"ngtr", [8815]}
  , ent.E{"nGtv", [8811, 824]}
  , ent.E{"nharr", [8622]}
  , ent.E{"nhArr", [8654]}
  , ent.E{"nhpar", [10994]}
  , ent.E{"ni", [8715]}
  , ent.E{"nis", [8956]}
  , ent.E{"nisd", [8954]}
  , ent.E{"niv", [8715]}
  , ent.E{"njcy", [1114]}
  , ent.E{"nlarr", [8602]}
  , ent.E{"nlArr", [8653]}
  , ent.E{"nldr", [8229]}
  , ent.E{"nlE", [8806, 824]}
  , ent.E{"nle", [8816]}
  , ent.E{"nleftarrow", [8602]}
  , ent.E{"nLeftarrow", [8653]}
  , ent.E{"nleftrightarrow", [8622]}
  , ent.E{"nLeftrightarrow", [8654]}
  , ent.E{"nleq", [8816]}
  , ent.E{"nleqq", [8806, 824]}
  , ent.E{"nleqslant", [10877, 824]}
  , ent.E{"nles", [10877, 824]}
  , ent.E{"nless", [8814]}
  , ent.E{"nLl", [8920, 824]}
  , ent.E{"nlsim", [8820]}
  , ent.E{"nLt", [8810, 8402]}
  , ent.E{"nlt", [8814]}
  , ent.E{"nltri", [8938]}
  , ent.E{"nltrie", [8940]}
  , ent.E{"nLtv", [8810, 824]}
  , ent.E{"nmid", [8740]}
  , ent.E{"nopf", [120159]}
  , ent.E{"not", [172]}
  , ent.E{"notin", [8713]}
  , ent.E{"notindot", [8949, 824]}
  , ent.E{"notinE", [8953, 824]}
  , ent.E{"notinva", [8713]}
  , ent.E{"notinvb", [8951]}
  , ent.E{"notinvc", [8950]}
  , ent.E{"notni", [8716]}
  , ent.E{"notniva", [8716]}
  , ent.E{"notnivb", [8958]}
  , ent.E{"notnivc", [8957]}
  , ent.E{"npar", [8742]}
  , ent.E{"nparallel", [8742]}
  , ent.E{"nparsl", [11005, 8421]}
  , ent.E{"npart", [8706, 824]}
  , ent.E{"npolint", [10772]}
  , ent.E{"npr", [8832]}
  , ent.E{"nprcue", [8928]}
  , ent.E{"npre", [10927, 824]}
  , ent.E{"nprec", [8832]}
  , ent.E{"npreceq", [10927, 824]}
  , ent.E{"nrarr", [8603]}
  , ent.E{"nrArr", [8655]}
  , ent.E{"nrarrc", [10547, 824]}
  , ent.E{"nrarrw", [8605, 824]}
  , ent.E{"nrightarrow", [8603]}
  , ent.E{"nRightarrow", [8655]}
  , ent.E{"nrtri", [8939]}
  , ent.E{"nrtrie", [8941]}
  , ent.E{"nsc", [8833]}
  , ent.E{"nsccue", [8929]}
  , ent.E{"nsce", [10928, 824]}
  , ent.E{"nscr", [120003]}
  , ent.E{"nshortmid", [8740]}
  , ent.E{"nshortparallel", [8742]}
  , ent.E{"nsim", [8769]}
  , ent.E{"nsime", [8772]}
  , ent.E{"nsimeq", [8772]}
  , ent.E{"nsmid", [8740]}
  , ent.E{"nspar", [8742]}
  , ent.E{"nsqsube", [8930]}
  , ent.E{"nsqsupe", [8931]}
  , ent.E{"nsub", [8836]}
  , ent.E{"nsube", [8840]}
  , ent.E{"nsubE", [10949, 824]}
  , ent.E{"nsubset", [8834, 8402]}
  , ent.E{"nsubseteq", [8840]}
  , ent.E{"nsubseteqq", [10949, 824]}
  , ent.E{"nsucc", [8833]}
  , ent.E{"nsucceq", [10928, 824]}
  , ent.E{"nsup", [8837]}
  , ent.E{"nsupe", [8841]}
  , ent.E{"nsupE", [10950, 824]}
  , ent.E{"nsupset", [8835, 8402]}
  , ent.E{"nsupseteq", [8841]}
  , ent.E{"nsupseteqq", [10950, 824]}
  , ent.E{"ntgl", [8825]}
  , ent.E{"ntilde", [241]}
  , ent.E{"ntlg", [8824]}
  , ent.E{"ntriangleleft", [8938]}
  , ent.E{"ntrianglelefteq", [8940]}
  , ent.E{"ntriangleright", [8939]}
  , ent.E{"ntrianglerighteq", [8941]}
  , ent.E{"nu", [957]}
  , ent.E{"num", [35]}
  , ent.E{"numero", [8470]}
  , ent.E{"numsp", [8199]}
  , ent.E{"nvap", [8781, 8402]}
  , ent.E{"nvdash", [8876]}
  , ent.E{"nvDash", [8877]}
  , ent.E{"nVdash", [8878]}
  , ent.E{"nVDash", [8879]}
  , ent.E{"nvge", [8805, 8402]}
  , ent.E{"nvgt", [62, 8402]}
  , ent.E{"nvHarr", [10500]}
  , ent.E{"nvinfin", [10718]}
  , ent.E{"nvlArr", [10498]}
  , ent.E{"nvle", [8804, 8402]}
  , ent.E{"nvlt", [60, 8402]}
  , ent.E{"nvltrie", [8884, 8402]}
  , ent.E{"nvrArr", [10499]}
  , ent.E{"nvrtrie", [8885, 8402]}
  , ent.E{"nvsim", [8764, 8402]}
  , ent.E{"nwarhk", [10531]}
  , ent.E{"nwarr", [8598]}
  , ent.E{"nwArr", [8662]}
  , ent.E{"nwarrow", [8598]}
  , ent.E{"nwnear", [10535]} ]

def ent.b.o() -> List<&2, ent.E>:
  [ ent.E{"oacute", [243]}
  , ent.E{"oast", [8859]}
  , ent.E{"ocir", [8858]}
  , ent.E{"ocirc", [244]}
  , ent.E{"ocy", [1086]}
  , ent.E{"odash", [8861]}
  , ent.E{"odblac", [337]}
  , ent.E{"odiv", [10808]}
  , ent.E{"odot", [8857]}
  , ent.E{"odsold", [10684]}
  , ent.E{"oelig", [339]}
  , ent.E{"ofcir", [10687]}
  , ent.E{"ofr", [120108]}
  , ent.E{"ogon", [731]}
  , ent.E{"ograve", [242]}
  , ent.E{"ogt", [10689]}
  , ent.E{"ohbar", [10677]}
  , ent.E{"ohm", [937]}
  , ent.E{"oint", [8750]}
  , ent.E{"olarr", [8634]}
  , ent.E{"olcir", [10686]}
  , ent.E{"olcross", [10683]}
  , ent.E{"oline", [8254]}
  , ent.E{"olt", [10688]}
  , ent.E{"omacr", [333]}
  , ent.E{"omega", [969]}
  , ent.E{"omicron", [959]}
  , ent.E{"omid", [10678]}
  , ent.E{"ominus", [8854]}
  , ent.E{"oopf", [120160]}
  , ent.E{"opar", [10679]}
  , ent.E{"operp", [10681]}
  , ent.E{"oplus", [8853]}
  , ent.E{"or", [8744]}
  , ent.E{"orarr", [8635]}
  , ent.E{"ord", [10845]}
  , ent.E{"order", [8500]}
  , ent.E{"orderof", [8500]}
  , ent.E{"ordf", [170]}
  , ent.E{"ordm", [186]}
  , ent.E{"origof", [8886]}
  , ent.E{"oror", [10838]}
  , ent.E{"orslope", [10839]}
  , ent.E{"orv", [10843]}
  , ent.E{"oS", [9416]}
  , ent.E{"oscr", [8500]}
  , ent.E{"oslash", [248]}
  , ent.E{"osol", [8856]}
  , ent.E{"otilde", [245]}
  , ent.E{"otimes", [8855]}
  , ent.E{"otimesas", [10806]}
  , ent.E{"ouml", [246]}
  , ent.E{"ovbar", [9021]} ]

def ent.b.p() -> List<&2, ent.E>:
  [ ent.E{"par", [8741]}
  , ent.E{"para", [182]}
  , ent.E{"parallel", [8741]}
  , ent.E{"parsim", [10995]}
  , ent.E{"parsl", [11005]}
  , ent.E{"part", [8706]}
  , ent.E{"pcy", [1087]}
  , ent.E{"percnt", [37]}
  , ent.E{"period", [46]}
  , ent.E{"permil", [8240]}
  , ent.E{"perp", [8869]}
  , ent.E{"pertenk", [8241]}
  , ent.E{"pfr", [120109]}
  , ent.E{"phi", [966]}
  , ent.E{"phiv", [981]}
  , ent.E{"phmmat", [8499]}
  , ent.E{"phone", [9742]}
  , ent.E{"pi", [960]}
  , ent.E{"pitchfork", [8916]}
  , ent.E{"piv", [982]}
  , ent.E{"planck", [8463]}
  , ent.E{"planckh", [8462]}
  , ent.E{"plankv", [8463]}
  , ent.E{"plus", [43]}
  , ent.E{"plusacir", [10787]}
  , ent.E{"plusb", [8862]}
  , ent.E{"pluscir", [10786]}
  , ent.E{"plusdo", [8724]}
  , ent.E{"plusdu", [10789]}
  , ent.E{"pluse", [10866]}
  , ent.E{"plusmn", [177]}
  , ent.E{"plussim", [10790]}
  , ent.E{"plustwo", [10791]}
  , ent.E{"pm", [177]}
  , ent.E{"pointint", [10773]}
  , ent.E{"popf", [120161]}
  , ent.E{"pound", [163]}
  , ent.E{"pr", [8826]}
  , ent.E{"prap", [10935]}
  , ent.E{"prcue", [8828]}
  , ent.E{"pre", [10927]}
  , ent.E{"prE", [10931]}
  , ent.E{"prec", [8826]}
  , ent.E{"precapprox", [10935]}
  , ent.E{"preccurlyeq", [8828]}
  , ent.E{"preceq", [10927]}
  , ent.E{"precnapprox", [10937]}
  , ent.E{"precneqq", [10933]}
  , ent.E{"precnsim", [8936]}
  , ent.E{"precsim", [8830]}
  , ent.E{"prime", [8242]}
  , ent.E{"primes", [8473]}
  , ent.E{"prnap", [10937]}
  , ent.E{"prnE", [10933]}
  , ent.E{"prnsim", [8936]}
  , ent.E{"prod", [8719]}
  , ent.E{"profalar", [9006]}
  , ent.E{"profline", [8978]}
  , ent.E{"profsurf", [8979]}
  , ent.E{"prop", [8733]}
  , ent.E{"propto", [8733]}
  , ent.E{"prsim", [8830]}
  , ent.E{"prurel", [8880]}
  , ent.E{"pscr", [120005]}
  , ent.E{"psi", [968]}
  , ent.E{"puncsp", [8200]} ]

def ent.b.q() -> List<&2, ent.E>:
  [ ent.E{"qfr", [120110]}
  , ent.E{"qint", [10764]}
  , ent.E{"qopf", [120162]}
  , ent.E{"qprime", [8279]}
  , ent.E{"qscr", [120006]}
  , ent.E{"quaternions", [8461]}
  , ent.E{"quatint", [10774]}
  , ent.E{"quest", [63]}
  , ent.E{"questeq", [8799]}
  , ent.E{"quot", [34]} ]

def ent.b.r() -> List<&2, ent.E>:
  [ ent.E{"rAarr", [8667]}
  , ent.E{"race", [8765, 817]}
  , ent.E{"racute", [341]}
  , ent.E{"radic", [8730]}
  , ent.E{"raemptyv", [10675]}
  , ent.E{"rang", [10217]}
  , ent.E{"rangd", [10642]}
  , ent.E{"range", [10661]}
  , ent.E{"rangle", [10217]}
  , ent.E{"raquo", [187]}
  , ent.E{"rarr", [8594]}
  , ent.E{"rArr", [8658]}
  , ent.E{"rarrap", [10613]}
  , ent.E{"rarrb", [8677]}
  , ent.E{"rarrbfs", [10528]}
  , ent.E{"rarrc", [10547]}
  , ent.E{"rarrfs", [10526]}
  , ent.E{"rarrhk", [8618]}
  , ent.E{"rarrlp", [8620]}
  , ent.E{"rarrpl", [10565]}
  , ent.E{"rarrsim", [10612]}
  , ent.E{"rarrtl", [8611]}
  , ent.E{"rarrw", [8605]}
  , ent.E{"ratail", [10522]}
  , ent.E{"rAtail", [10524]}
  , ent.E{"ratio", [8758]}
  , ent.E{"rationals", [8474]}
  , ent.E{"rbarr", [10509]}
  , ent.E{"rBarr", [10511]}
  , ent.E{"rbbrk", [10099]}
  , ent.E{"rbrace", [125]}
  , ent.E{"rbrack", [93]}
  , ent.E{"rbrke", [10636]}
  , ent.E{"rbrksld", [10638]}
  , ent.E{"rbrkslu", [10640]}
  , ent.E{"rcaron", [345]}
  , ent.E{"rcedil", [343]}
  , ent.E{"rceil", [8969]}
  , ent.E{"rcub", [125]}
  , ent.E{"rcy", [1088]}
  , ent.E{"rdca", [10551]}
  , ent.E{"rdldhar", [10601]}
  , ent.E{"rdquo", [8221]}
  , ent.E{"rdquor", [8221]}
  , ent.E{"rdsh", [8627]}
  , ent.E{"real", [8476]}
  , ent.E{"realine", [8475]}
  , ent.E{"realpart", [8476]}
  , ent.E{"reals", [8477]}
  , ent.E{"rect", [9645]}
  , ent.E{"reg", [174]}
  , ent.E{"rfisht", [10621]}
  , ent.E{"rfloor", [8971]}
  , ent.E{"rfr", [120111]}
  , ent.E{"rHar", [10596]}
  , ent.E{"rhard", [8641]}
  , ent.E{"rharu", [8640]}
  , ent.E{"rharul", [10604]}
  , ent.E{"rho", [961]}
  , ent.E{"rhov", [1009]}
  , ent.E{"rightarrow", [8594]}
  , ent.E{"rightarrowtail", [8611]}
  , ent.E{"rightharpoondown", [8641]}
  , ent.E{"rightharpoonup", [8640]}
  , ent.E{"rightleftarrows", [8644]}
  , ent.E{"rightleftharpoons", [8652]}
  , ent.E{"rightrightarrows", [8649]}
  , ent.E{"rightsquigarrow", [8605]}
  , ent.E{"rightthreetimes", [8908]}
  , ent.E{"ring", [730]}
  , ent.E{"risingdotseq", [8787]}
  , ent.E{"rlarr", [8644]}
  , ent.E{"rlhar", [8652]}
  , ent.E{"rlm", [8207]}
  , ent.E{"rmoust", [9137]}
  , ent.E{"rmoustache", [9137]}
  , ent.E{"rnmid", [10990]}
  , ent.E{"roang", [10221]}
  , ent.E{"roarr", [8702]}
  , ent.E{"robrk", [10215]}
  , ent.E{"ropar", [10630]}
  , ent.E{"ropf", [120163]}
  , ent.E{"roplus", [10798]}
  , ent.E{"rotimes", [10805]}
  , ent.E{"rpar", [41]}
  , ent.E{"rpargt", [10644]}
  , ent.E{"rppolint", [10770]}
  , ent.E{"rrarr", [8649]}
  , ent.E{"rsaquo", [8250]}
  , ent.E{"rscr", [120007]}
  , ent.E{"rsh", [8625]}
  , ent.E{"rsqb", [93]}
  , ent.E{"rsquo", [8217]}
  , ent.E{"rsquor", [8217]}
  , ent.E{"rthree", [8908]}
  , ent.E{"rtimes", [8906]}
  , ent.E{"rtri", [9657]}
  , ent.E{"rtrie", [8885]}
  , ent.E{"rtrif", [9656]}
  , ent.E{"rtriltri", [10702]}
  , ent.E{"ruluhar", [10600]}
  , ent.E{"rx", [8478]} ]

def ent.b.s() -> List<&2, ent.E>:
  [ ent.E{"sacute", [347]}
  , ent.E{"sbquo", [8218]}
  , ent.E{"sc", [8827]}
  , ent.E{"scap", [10936]}
  , ent.E{"scaron", [353]}
  , ent.E{"sccue", [8829]}
  , ent.E{"sce", [10928]}
  , ent.E{"scE", [10932]}
  , ent.E{"scedil", [351]}
  , ent.E{"scirc", [349]}
  , ent.E{"scnap", [10938]}
  , ent.E{"scnE", [10934]}
  , ent.E{"scnsim", [8937]}
  , ent.E{"scpolint", [10771]}
  , ent.E{"scsim", [8831]}
  , ent.E{"scy", [1089]}
  , ent.E{"sdot", [8901]}
  , ent.E{"sdotb", [8865]}
  , ent.E{"sdote", [10854]}
  , ent.E{"searhk", [10533]}
  , ent.E{"searr", [8600]}
  , ent.E{"seArr", [8664]}
  , ent.E{"searrow", [8600]}
  , ent.E{"sect", [167]}
  , ent.E{"semi", [59]}
  , ent.E{"seswar", [10537]}
  , ent.E{"setminus", [8726]}
  , ent.E{"setmn", [8726]}
  , ent.E{"sext", [10038]}
  , ent.E{"sfr", [120112]}
  , ent.E{"sfrown", [8994]}
  , ent.E{"sharp", [9839]}
  , ent.E{"shchcy", [1097]}
  , ent.E{"shcy", [1096]}
  , ent.E{"shortmid", [8739]}
  , ent.E{"shortparallel", [8741]}
  , ent.E{"shy", [173]}
  , ent.E{"sigma", [963]}
  , ent.E{"sigmaf", [962]}
  , ent.E{"sigmav", [962]}
  , ent.E{"sim", [8764]}
  , ent.E{"simdot", [10858]}
  , ent.E{"sime", [8771]}
  , ent.E{"simeq", [8771]}
  , ent.E{"simg", [10910]}
  , ent.E{"simgE", [10912]}
  , ent.E{"siml", [10909]}
  , ent.E{"simlE", [10911]}
  , ent.E{"simne", [8774]}
  , ent.E{"simplus", [10788]}
  , ent.E{"simrarr", [10610]}
  , ent.E{"slarr", [8592]}
  , ent.E{"smallsetminus", [8726]}
  , ent.E{"smashp", [10803]}
  , ent.E{"smeparsl", [10724]}
  , ent.E{"smid", [8739]}
  , ent.E{"smile", [8995]}
  , ent.E{"smt", [10922]}
  , ent.E{"smte", [10924]}
  , ent.E{"smtes", [10924, 65024]}
  , ent.E{"softcy", [1100]}
  , ent.E{"sol", [47]}
  , ent.E{"solb", [10692]}
  , ent.E{"solbar", [9023]}
  , ent.E{"sopf", [120164]}
  , ent.E{"spades", [9824]}
  , ent.E{"spadesuit", [9824]}
  , ent.E{"spar", [8741]}
  , ent.E{"sqcap", [8851]}
  , ent.E{"sqcaps", [8851, 65024]}
  , ent.E{"sqcup", [8852]}
  , ent.E{"sqcups", [8852, 65024]}
  , ent.E{"sqsub", [8847]}
  , ent.E{"sqsube", [8849]}
  , ent.E{"sqsubset", [8847]}
  , ent.E{"sqsubseteq", [8849]}
  , ent.E{"sqsup", [8848]}
  , ent.E{"sqsupe", [8850]}
  , ent.E{"sqsupset", [8848]}
  , ent.E{"sqsupseteq", [8850]}
  , ent.E{"squ", [9633]}
  , ent.E{"square", [9633]}
  , ent.E{"squarf", [9642]}
  , ent.E{"squf", [9642]}
  , ent.E{"srarr", [8594]}
  , ent.E{"sscr", [120008]}
  , ent.E{"ssetmn", [8726]}
  , ent.E{"ssmile", [8995]}
  , ent.E{"sstarf", [8902]}
  , ent.E{"star", [9734]}
  , ent.E{"starf", [9733]}
  , ent.E{"straightepsilon", [1013]}
  , ent.E{"straightphi", [981]}
  , ent.E{"strns", [175]}
  , ent.E{"sub", [8834]}
  , ent.E{"subdot", [10941]}
  , ent.E{"sube", [8838]}
  , ent.E{"subE", [10949]}
  , ent.E{"subedot", [10947]}
  , ent.E{"submult", [10945]}
  , ent.E{"subne", [8842]}
  , ent.E{"subnE", [10955]}
  , ent.E{"subplus", [10943]}
  , ent.E{"subrarr", [10617]}
  , ent.E{"subset", [8834]}
  , ent.E{"subseteq", [8838]}
  , ent.E{"subseteqq", [10949]}
  , ent.E{"subsetneq", [8842]}
  , ent.E{"subsetneqq", [10955]}
  , ent.E{"subsim", [10951]}
  , ent.E{"subsub", [10965]}
  , ent.E{"subsup", [10963]}
  , ent.E{"succ", [8827]}
  , ent.E{"succapprox", [10936]}
  , ent.E{"succcurlyeq", [8829]}
  , ent.E{"succeq", [10928]}
  , ent.E{"succnapprox", [10938]}
  , ent.E{"succneqq", [10934]}
  , ent.E{"succnsim", [8937]}
  , ent.E{"succsim", [8831]}
  , ent.E{"sum", [8721]}
  , ent.E{"sung", [9834]}
  , ent.E{"sup1", [185]}
  , ent.E{"sup2", [178]}
  , ent.E{"sup3", [179]}
  , ent.E{"sup", [8835]}
  , ent.E{"supdot", [10942]}
  , ent.E{"supdsub", [10968]}
  , ent.E{"supe", [8839]}
  , ent.E{"supE", [10950]}
  , ent.E{"supedot", [10948]}
  , ent.E{"suphsol", [10185]}
  , ent.E{"suphsub", [10967]}
  , ent.E{"suplarr", [10619]}
  , ent.E{"supmult", [10946]}
  , ent.E{"supne", [8843]}
  , ent.E{"supnE", [10956]}
  , ent.E{"supplus", [10944]}
  , ent.E{"supset", [8835]}
  , ent.E{"supseteq", [8839]}
  , ent.E{"supseteqq", [10950]}
  , ent.E{"supsetneq", [8843]}
  , ent.E{"supsetneqq", [10956]}
  , ent.E{"supsim", [10952]}
  , ent.E{"supsub", [10964]}
  , ent.E{"supsup", [10966]}
  , ent.E{"swarhk", [10534]}
  , ent.E{"swarr", [8601]}
  , ent.E{"swArr", [8665]}
  , ent.E{"swarrow", [8601]}
  , ent.E{"swnwar", [10538]}
  , ent.E{"szlig", [223]} ]

def ent.b.t() -> List<&2, ent.E>:
  [ ent.E{"target", [8982]}
  , ent.E{"tau", [964]}
  , ent.E{"tbrk", [9140]}
  , ent.E{"tcaron", [357]}
  , ent.E{"tcedil", [355]}
  , ent.E{"tcy", [1090]}
  , ent.E{"tdot", [8411]}
  , ent.E{"telrec", [8981]}
  , ent.E{"tfr", [120113]}
  , ent.E{"there4", [8756]}
  , ent.E{"therefore", [8756]}
  , ent.E{"theta", [952]}
  , ent.E{"thetasym", [977]}
  , ent.E{"thetav", [977]}
  , ent.E{"thickapprox", [8776]}
  , ent.E{"thicksim", [8764]}
  , ent.E{"thinsp", [8201]}
  , ent.E{"thkap", [8776]}
  , ent.E{"thksim", [8764]}
  , ent.E{"thorn", [254]}
  , ent.E{"tilde", [732]}
  , ent.E{"times", [215]}
  , ent.E{"timesb", [8864]}
  , ent.E{"timesbar", [10801]}
  , ent.E{"timesd", [10800]}
  , ent.E{"tint", [8749]}
  , ent.E{"toea", [10536]}
  , ent.E{"top", [8868]}
  , ent.E{"topbot", [9014]}
  , ent.E{"topcir", [10993]}
  , ent.E{"topf", [120165]}
  , ent.E{"topfork", [10970]}
  , ent.E{"tosa", [10537]}
  , ent.E{"tprime", [8244]}
  , ent.E{"trade", [8482]}
  , ent.E{"triangle", [9653]}
  , ent.E{"triangledown", [9663]}
  , ent.E{"triangleleft", [9667]}
  , ent.E{"trianglelefteq", [8884]}
  , ent.E{"triangleq", [8796]}
  , ent.E{"triangleright", [9657]}
  , ent.E{"trianglerighteq", [8885]}
  , ent.E{"tridot", [9708]}
  , ent.E{"trie", [8796]}
  , ent.E{"triminus", [10810]}
  , ent.E{"triplus", [10809]}
  , ent.E{"trisb", [10701]}
  , ent.E{"tritime", [10811]}
  , ent.E{"trpezium", [9186]}
  , ent.E{"tscr", [120009]}
  , ent.E{"tscy", [1094]}
  , ent.E{"tshcy", [1115]}
  , ent.E{"tstrok", [359]}
  , ent.E{"twixt", [8812]}
  , ent.E{"twoheadleftarrow", [8606]}
  , ent.E{"twoheadrightarrow", [8608]} ]

def ent.b.u() -> List<&2, ent.E>:
  [ ent.E{"uacute", [250]}
  , ent.E{"uarr", [8593]}
  , ent.E{"uArr", [8657]}
  , ent.E{"ubrcy", [1118]}
  , ent.E{"ubreve", [365]}
  , ent.E{"ucirc", [251]}
  , ent.E{"ucy", [1091]}
  , ent.E{"udarr", [8645]}
  , ent.E{"udblac", [369]}
  , ent.E{"udhar", [10606]}
  , ent.E{"ufisht", [10622]}
  , ent.E{"ufr", [120114]}
  , ent.E{"ugrave", [249]}
  , ent.E{"uHar", [10595]}
  , ent.E{"uharl", [8639]}
  , ent.E{"uharr", [8638]}
  , ent.E{"uhblk", [9600]}
  , ent.E{"ulcorn", [8988]}
  , ent.E{"ulcorner", [8988]}
  , ent.E{"ulcrop", [8975]}
  , ent.E{"ultri", [9720]}
  , ent.E{"umacr", [363]}
  , ent.E{"uml", [168]}
  , ent.E{"uogon", [371]}
  , ent.E{"uopf", [120166]}
  , ent.E{"uparrow", [8593]}
  , ent.E{"updownarrow", [8597]}
  , ent.E{"upharpoonleft", [8639]}
  , ent.E{"upharpoonright", [8638]}
  , ent.E{"uplus", [8846]}
  , ent.E{"upsi", [965]}
  , ent.E{"upsih", [978]}
  , ent.E{"upsilon", [965]}
  , ent.E{"upuparrows", [8648]}
  , ent.E{"urcorn", [8989]}
  , ent.E{"urcorner", [8989]}
  , ent.E{"urcrop", [8974]}
  , ent.E{"uring", [367]}
  , ent.E{"urtri", [9721]}
  , ent.E{"uscr", [120010]}
  , ent.E{"utdot", [8944]}
  , ent.E{"utilde", [361]}
  , ent.E{"utri", [9653]}
  , ent.E{"utrif", [9652]}
  , ent.E{"uuarr", [8648]}
  , ent.E{"uuml", [252]}
  , ent.E{"uwangle", [10663]} ]

def ent.b.v() -> List<&2, ent.E>:
  [ ent.E{"vangrt", [10652]}
  , ent.E{"varepsilon", [1013]}
  , ent.E{"varkappa", [1008]}
  , ent.E{"varnothing", [8709]}
  , ent.E{"varphi", [981]}
  , ent.E{"varpi", [982]}
  , ent.E{"varpropto", [8733]}
  , ent.E{"varr", [8597]}
  , ent.E{"vArr", [8661]}
  , ent.E{"varrho", [1009]}
  , ent.E{"varsigma", [962]}
  , ent.E{"varsubsetneq", [8842, 65024]}
  , ent.E{"varsubsetneqq", [10955, 65024]}
  , ent.E{"varsupsetneq", [8843, 65024]}
  , ent.E{"varsupsetneqq", [10956, 65024]}
  , ent.E{"vartheta", [977]}
  , ent.E{"vartriangleleft", [8882]}
  , ent.E{"vartriangleright", [8883]}
  , ent.E{"vBar", [10984]}
  , ent.E{"vBarv", [10985]}
  , ent.E{"vcy", [1074]}
  , ent.E{"vdash", [8866]}
  , ent.E{"vDash", [8872]}
  , ent.E{"vee", [8744]}
  , ent.E{"veebar", [8891]}
  , ent.E{"veeeq", [8794]}
  , ent.E{"vellip", [8942]}
  , ent.E{"verbar", [124]}
  , ent.E{"vert", [124]}
  , ent.E{"vfr", [120115]}
  , ent.E{"vltri", [8882]}
  , ent.E{"vnsub", [8834, 8402]}
  , ent.E{"vnsup", [8835, 8402]}
  , ent.E{"vopf", [120167]}
  , ent.E{"vprop", [8733]}
  , ent.E{"vrtri", [8883]}
  , ent.E{"vscr", [120011]}
  , ent.E{"vsubne", [8842, 65024]}
  , ent.E{"vsubnE", [10955, 65024]}
  , ent.E{"vsupne", [8843, 65024]}
  , ent.E{"vsupnE", [10956, 65024]}
  , ent.E{"vzigzag", [10650]} ]

def ent.b.w() -> List<&2, ent.E>:
  [ ent.E{"wcirc", [373]}
  , ent.E{"wedbar", [10847]}
  , ent.E{"wedge", [8743]}
  , ent.E{"wedgeq", [8793]}
  , ent.E{"weierp", [8472]}
  , ent.E{"wfr", [120116]}
  , ent.E{"wopf", [120168]}
  , ent.E{"wp", [8472]}
  , ent.E{"wr", [8768]}
  , ent.E{"wreath", [8768]}
  , ent.E{"wscr", [120012]} ]

def ent.b.x() -> List<&2, ent.E>:
  [ ent.E{"xcap", [8898]}
  , ent.E{"xcirc", [9711]}
  , ent.E{"xcup", [8899]}
  , ent.E{"xdtri", [9661]}
  , ent.E{"xfr", [120117]}
  , ent.E{"xharr", [10231]}
  , ent.E{"xhArr", [10234]}
  , ent.E{"xi", [958]}
  , ent.E{"xlarr", [10229]}
  , ent.E{"xlArr", [10232]}
  , ent.E{"xmap", [10236]}
  , ent.E{"xnis", [8955]}
  , ent.E{"xodot", [10752]}
  , ent.E{"xopf", [120169]}
  , ent.E{"xoplus", [10753]}
  , ent.E{"xotime", [10754]}
  , ent.E{"xrarr", [10230]}
  , ent.E{"xrArr", [10233]}
  , ent.E{"xscr", [120013]}
  , ent.E{"xsqcup", [10758]}
  , ent.E{"xuplus", [10756]}
  , ent.E{"xutri", [9651]}
  , ent.E{"xvee", [8897]}
  , ent.E{"xwedge", [8896]} ]

def ent.b.y() -> List<&2, ent.E>:
  [ ent.E{"yacute", [253]}
  , ent.E{"yacy", [1103]}
  , ent.E{"ycirc", [375]}
  , ent.E{"ycy", [1099]}
  , ent.E{"yen", [165]}
  , ent.E{"yfr", [120118]}
  , ent.E{"yicy", [1111]}
  , ent.E{"yopf", [120170]}
  , ent.E{"yscr", [120014]}
  , ent.E{"yucy", [1102]}
  , ent.E{"yuml", [255]} ]

def ent.b.z() -> List<&2, ent.E>:
  [ ent.E{"zacute", [378]}
  , ent.E{"zcaron", [382]}
  , ent.E{"zcy", [1079]}
  , ent.E{"zdot", [380]}
  , ent.E{"zeetrf", [8488]}
  , ent.E{"zeta", [950]}
  , ent.E{"zfr", [120119]}
  , ent.E{"zhcy", [1078]}
  , ent.E{"zigrarr", [8669]}
  , ent.E{"zopf", [120171]}
  , ent.E{"zscr", [120015]}
  , ent.E{"zwj", [8205]}
  , ent.E{"zwnj", [8204]} ]

# the names that start with c
def ent.bucket(+c: U32) -> List<&2, ent.E>:
  ent.if(List<&2, ent.E>, U32.is_lt(c, 97), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 78), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 71), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 68), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 66), u => ent.b.A(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 67), u => ent.b.B(), u => ent.b.C())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 69), u => ent.b.D(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 70), u => ent.b.E(), u => ent.b.F()))), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 74), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 72), u => ent.b.G(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 73), u => ent.b.H(), u => ent.b.I())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 76), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 75), u => ent.b.J(), u => ent.b.K()), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 77), u => ent.b.L(), u => ent.b.M())))), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 84), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 81), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 79), u => ent.b.N(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 80), u => ent.b.O(), u => ent.b.P())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 82), u => ent.b.Q(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 83), u => ent.b.R(), u => ent.b.S()))), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 87), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 85), u => ent.b.T(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 86), u => ent.b.U(), u => ent.b.V())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 89), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 88), u => ent.b.W(), u => ent.b.X()), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 90), u => ent.b.Y(), u => ent.b.Z()))))), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 110), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 103), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 100), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 98), u => ent.b.a(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 99), u => ent.b.b(), u => ent.b.c())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 101), u => ent.b.d(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 102), u => ent.b.e(), u => ent.b.f()))), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 106), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 104), u => ent.b.g(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 105), u => ent.b.h(), u => ent.b.i())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 108), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 107), u => ent.b.j(), u => ent.b.k()), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 109), u => ent.b.l(), u => ent.b.m())))), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 116), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 113), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 111), u => ent.b.n(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 112), u => ent.b.o(), u => ent.b.p())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 114), u => ent.b.q(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 115), u => ent.b.r(), u => ent.b.s()))), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 119), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 117), u => ent.b.t(), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 118), u => ent.b.u(), u => ent.b.v())), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 121), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 120), u => ent.b.w(), u => ent.b.x()), u => ent.if(List<&2, ent.E>, U32.is_lt(c, 122), u => ent.b.y(), u => ent.b.z()))))))

def ent.str(cs: List<&2, U32>) -> String:
  match cs:
    case Nil{}:
      ""
    case Con{c, t}:
      SCon{Chr{c}, ent.str(t)}

def ent.find(es: List<&2, ent.E>, +name: String) -> Maybe<&2, String>:
  match es:
    case Nil{}:
      None{}
    case Con{ent.E{+k, +v}, t}:
      ent.if(Maybe<&2, String>, String.eq(k, name), u => Some{ent.str(v)}, u => ent.find(t, name))

def ent.first(s: String) -> U32:
  match s:
    case SNil{}:
      0
    case SCon{Chr{c}, t}:
      c

# what the entity &name; stands for, if HTML5 names it
def ent.lookup(+name: String) -> Maybe<&2, String>:
  ent.find(ent.bucket(ent.first(name)), name)

