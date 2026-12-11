*ReCreate all FoxBin2Prg files from there text representation and compile

DO FoxBin2Prg.PRG WITH JUSTPATH(FULLPATH("","")),"Prg2Bin",,,,,,,,,FULLPATH("Create_FoxBin2Prg.cfg","")

CLEAR ALL

LOCAL lcCurDir
m.lcCurDir = sys(5) + curDir()

BUILD EXE FoxBin2Prg.EXE FROM FoxBin2Prg.pjx RECOMPILE

CD Fb2P_Diff
BUILD EXE (m.lcCurDir +"Fb2P_Diff.EXE") FROM Fb2P_Diff.pjx RECOMPILE

CD ..\FileName_Caps
BUILD EXE (m.lcCurDir +"FileName_Caps.EXE") FROM FileName_Caps.pjx RECOMPILE
CD ..

