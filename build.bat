@SET dictionary=generated_dictionary.h
@SET source1=game.inf
@SET source2=parser.inf
@SET outfile=game.z3
@SET debug_outfile=game_debug.z3
@SET compiler=..\PunyInform\inform6.exe
ruby build_dictionary.rb %dictionary% %source1% %source2%
ruby transform_code.rb %dictionary% %source1% %source2%
%compiler% $OMIT_SYMBOL_TABLE=0 -v3eD -Cu $#RUNTIME_ERRORS=2 %1 %2 %3 %4 %5 generated_%source1% %debug_outfile%
%compiler% $OMIT_SYMBOL_TABLE=1 -v3es -Cu $#RUNTIME_ERRORS=0 %1 %2 %3 %4 %5 generated_%source1% %outfile%
