package compiler.lexical;

import compiler.syntax.sym;
import compiler.lexical.Token;
import es.uned.lsi.compiler.lexical.ScannerIF;
import es.uned.lsi.compiler.lexical.LexicalError;
import es.uned.lsi.compiler.lexical.LexicalErrorManager;

// incluir aqui, si es necesario otras importaciones

%%
 
%public
%class Scanner
%char
%line
%column
%cup
%unicode


%implements ScannerIF
%scanerror LexicalError

// incluir aqui, si es necesario otras directivas

%{
  LexicalErrorManager lexicalErrorManager = new LexicalErrorManager ();
  private int commentCount = 0;
  
  Token createToken (int x)	{
 	Token token = new Token (x);
 	token.setLine (yyline + 1);
 	token.setColumn (yycolumn + 1);
 	token.setLexema (yytext ());
 	return token;
  }
%}  
  
%eof{
 
// bloque de control de  comentarios
 
if (commentCount!=0){
LexicalError error = new LexicalError ("Comentario(s) sin cerrar");
error.setLine (yyline + 1);
error.setColumn (yycolumn + 1);
error.setLexema (yytext ());
lexicalErrorManager.lexicalFatalError (error);
}

%eof}

ESPACIO_BLANCO=[ \t\r\n\f]
fin = "fin"{ESPACIO_BLANCO}
ID = [a-zA-Z]([a-zA-Z]|[0-9])*
NUM = 0|[1-9][0-9]* 
STRING = \".*\"
ABRIR_COMEN = "/*"
CERRAR_COMEN = "*/"


%x COMMENT

%%

<YYINITIAL> 
{

	"{"			{return createToken (sym.LLAVEA);}
	"}"			{return createToken (sym.LLAVEC);}
    "#"			{return createToken (sym.ALMO);}       			       
    "!"  		{return createToken (sym.NOT);}
	"&&"  		{return createToken (sym.AND);}
	"("  		{return createToken (sym.PARA);}
	")"  		{return createToken (sym.PARC);}
	"*"  		{return createToken (sym.MULT);}
	"++"  		{return createToken (sym.INCREM);}
	"+="  		{return createToken (sym.ASIGNSUMA);}
	"+"  		{return createToken (sym.SUMA);}
	","  		{return createToken (sym.COMA);}
	":"  		{return createToken (sym.DOSPUNTOS);}
	";"  		{return createToken (sym.PUNTOCOMA);}
	"<"  		{return createToken (sym.MENOR);}
	"=="  		{return createToken (sym.IGUAL);}
	"="  		{return createToken (sym.ASIGN);}
	"["  		{return createToken (sym.CORCHA);}
	"]"  		{return createToken (sym.CORCHC);}
	"alternativas"  		{return createToken (sym.SWITCH);}
	"caso"  		{return createToken (sym.CASE);}
	"constante"  		{return createToken (sym.CONST);}
	"corte"  		{return createToken (sym.BREAK);}
	"devuelve"  		{return createToken (sym.RETURN);}
	"entero"  		{return createToken (sym.INT);}
	"escribe"  		{return createToken (sym.PRINT);}
	"escribeEnt"  		{return createToken (sym.PRINTINT);}
	"mientras"  		{return createToken (sym.WHILE);}
	"pordefecto"  		{return createToken (sym.DEFAULT);}
	"principal"  		{return createToken (sym.MAIN);}
	"si"  		{return createToken (sym.IF);}
	"sino"  		{return createToken (sym.ELSE);}
	"tipo"  		{return createToken (sym.TYPE);}
	"vacio"  		{return createToken (sym.VOID);}
	{ID}  		{return createToken (sym.IDEN);}
	{NUM}  		{return createToken (sym.NUME);}
	{STRING}  		{return createToken (sym.CADENA);}
    {ESPACIO_BLANCO}  		{}
	{fin}  		{} 
	{ABRIR_COMEN}   {commentCount++; yybegin(COMMENT);}
	
    // error en caso de coincidir con ning�n patr�n
	[^]     
                        {                                               
                           LexicalError error = new LexicalError ();
                           error.setLine (yyline + 1);
                           error.setColumn (yycolumn + 1);
                           error.setLexema (yytext ());
                           lexicalErrorManager.lexicalError (error);
                        }
               
}
                    
<COMMENT> {
 {ABRIR_COMEN} {commentCount++;}
 {CERRAR_COMEN} {if ((--commentCount)==0){yybegin(YYINITIAL);}}
 [^]    {}
}
