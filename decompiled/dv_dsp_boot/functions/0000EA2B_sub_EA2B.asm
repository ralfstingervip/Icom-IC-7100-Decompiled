; ============================================================================
; Function: sub_EA2B
; Address:  0x0000EA2B - 0x0000EB8A (size=351 bytes, chunks=1)
; Callers (1):
;   <- 0x0000ED5E (sub_ED4B) [Code_Near_Call]
; Callees (2):
;   -> 0x0000EE14 (sub_EE14) [Code_Near_Call]
;   -> 0x0000EA08 (sub_EA08) [Code_Near_Call]
; ============================================================================

sub_EA2B:
  ; XREF IN: 0x0000ED5E(Code_Near_Call)
  0000EA2B  5066              psh     T2
  0000EA2D  4EFE              aadd    #-2, SP
  0000EA2F  6C00EE14          call    sub_EE14  ; XREF OUT: 0x0000EE14:sub_EE14
  0000EA33  6D14014D          bcc     loc_EB84, T0 != #0  ; XREF OUT: 0x0000EB84:loc_EB84
  0000EA37  A931002C13        mov     *(#word_5826), AR1  ; XREF OUT: 0x00005826:word_5826
  0000EA3C  6D090144          bcc     loc_EB84, AR1 == #0  ; XREF OUT: 0x0000EB84:loc_EB84
  0000EA40  A631002C0F        mov     *(#word_581E), T2  ; XREF OUT: 0x0000581E:word_581E
  0000EA45  6396              bcc     loc_EA4E, T2 != #0  ; XREF OUT: 0x0000EA4E:loc_EA4E
  0000EA47  A631002C0E        mov     *(#word_581C), T2  ; XREF OUT: 0x0000581C:word_581C
  0000EA4C  4A00              b       loc_EA4E  ; XREF OUT: 0x0000EA4E:loc_EA4E
loc_EA4E:
  ; XREF IN: 0x0000EA45(Code_Near_Jump), 0x0000EA4C(Code_Near_Jump), 0x0000EB6C(Code_Near_Jump)
  0000EA4E  6D060094          bcc     loc_EAE6, T2 == #0  ; XREF OUT: 0x0000EAE6:loc_EAE6
  0000EA52  3C69              mov     #6, AR1
  0000EA54  126094            cmpu    T2 == AR1, TC1
  0000EA57  21                || nop
  0000EA58  04645F            bcc     loc_EABA, TC1  ; XREF OUT: 0x0000EABA:loc_EABA
  0000EA5B  3CC9              mov     #0Ch, AR1
  0000EA5D  126094            cmpu    T2 == AR1, TC1
  0000EA60  21                || nop
  0000EA61  046431            bcc     loc_EA95, TC1  ; XREF OUT: 0x0000EA95:loc_EA95
  0000EA64  3CE9              mov     #0Eh, AR1
  0000EA66  126094            cmpu    T2 == AR1, TC1
  0000EA69  21                || nop
  0000EA6A  6D7400DF          bcc     loc_EB4D, !TC1  ; XREF OUT: 0x0000EB4D:loc_EB4D
  0000EA6E  FB0200FF          mov     #0FFh, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0000EA72  DC31D0002C13      btst    #0Dh, *(#word_5826), TC1  ; XREF OUT: 0x00005826:word_5826
  0000EA78  3C09              mov     #0, AR1
  0000EA7A  9EF4              xccpart !TC1
  0000EA7C  6D7400CF          bcc     loc_EB4F, !TC1  ; XREF OUT: 0x0000EB4F:loc_EB4F
  0000EA80  F431DFFF002C13    and     #0DFFFh, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000EA87  9048              mov     XSP, XAR0
  0000EA89  B403              amar    *AR0+
  0000EA8B  2364              || mov T2, T0
  0000EA8D  08FF78            call    sub_EA08  ; XREF OUT: 0x0000EA08:sub_EA08
  0000EA90  3C19              mov     #1, AR1
  0000EA92  0600BA            b       loc_EB4F  ; XREF OUT: 0x0000EB4F:loc_EB4F
loc_EA95:
  ; XREF IN: 0x0000EA61(Code_Near_Jump)
  0000EA95  FB0000FF          mov     #0FFh, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0000EA99  DC31B0002C13      btst    #0Bh, *(#word_5826), TC1  ; XREF OUT: 0x00005826:word_5826
  0000EA9F  3C09              mov     #0, AR1
  0000EAA1  9EF4              xccpart !TC1
  0000EAA3  6D7400A8          bcc     loc_EB4F, !TC1  ; XREF OUT: 0x0000EB4F:loc_EB4F
  0000EAA7  F431F7FF002C13    and     #0F7FFh, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000EAAE  9048              mov     XSP, XAR0
  0000EAB0  2264              mov     T2, T0
  0000EAB2  08FF53            call    sub_EA08  ; XREF OUT: 0x0000EA08:sub_EA08
  0000EAB5  3C19              mov     #1, AR1
  0000EAB7  060095            b       loc_EB4F  ; XREF OUT: 0x0000EB4F:loc_EB4F
loc_EABA:
  ; XREF IN: 0x0000EA58(Code_Near_Jump)
  0000EABA  DC31E0002C13      btst    #0Eh, *(#word_5826), TC1  ; XREF OUT: 0x00005826:word_5826
  0000EAC0  3C09              mov     #0, AR1
  0000EAC2  9EF4              xccpart !TC1
  0000EAC4  6D740087          bcc     loc_EB4F, !TC1  ; XREF OUT: 0x0000EB4F:loc_EB4F
  0000EAC8  EC318E002B07      amar    *(#word_560E), XAR0  ; XREF OUT: 0x0000560E:word_560E
  0000EACE  A90D010C          mov     *AR0(#10Ch), AR1
  0000EAD2  EC1C92            bclr    @0Eh, AR1
  0000EAD5  C90D010C          mov     AR1, *AR0(#10Ch)
  0000EAD9  146084            aadd    #60h, AR0
  0000EADC  2364              || mov T2, T0
  0000EADE  08FF27            call    sub_EA08  ; XREF OUT: 0x0000EA08:sub_EA08
  0000EAE1  3C19              mov     #1, AR1
  0000EAE3  060069            b       loc_EB4F  ; XREF OUT: 0x0000EB4F:loc_EB4F
loc_EAE6:
  ; XREF IN: 0x0000EA4E(Code_Near_Jump)
  0000EAE6  DC3100002C13      btst    #0, *(#word_5826), TC1  ; XREF OUT: 0x00005826:word_5826
  0000EAEC  3C09              mov     #0, AR1
  0000EAEE  9EF4              xccpart !TC1
  0000EAF0  04745C            bcc     loc_EB4F, !TC1  ; XREF OUT: 0x0000EB4F:loc_EB4F
  0000EAF3  EC318E002B07      amar    *(#word_560E), XAR0  ; XREF OUT: 0x0000560E:word_560E
  0000EAF9  A90D010C          mov     *AR0(#10Ch), AR1
  0000EAFD  EC0092            bclr    @0, AR1
  0000EB00  C931002C13        mov     AR1, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000EB05  E60D00000A        mov     #0, *AR0(#0Ah)
  0000EB0A  E60D01000B        mov     #1, *AR0(#0Bh)
  0000EB0F  E60D00000C        mov     #0, *AR0(#0Ch)
  0000EB14  E60D00000D        mov     #0, *AR0(#0Dh)
  0000EB19  E60D00000E        mov     #0, *AR0(#0Eh)
  0000EB1E  E60D00000F        mov     #0, *AR0(#0Fh)
  0000EB23  E60D000010        mov     #0, *AR0(#10h)
  0000EB28  E60D000011        mov     #0, *AR0(#11h)
  0000EB2D  E60D000012        mov     #0, *AR0(#12h)
  0000EB32  E60D000013        mov     #0, *AR0(#13h)
  0000EB37  E60D000014        mov     #0, *AR0(#14h)
  0000EB3C  E60D000015        mov     #0, *AR0(#15h)
  0000EB41  140A84            aadd    #0Ah, AR0
  0000EB44  2364              || mov T2, T0
  0000EB46  08FEBF            call    sub_EA08  ; XREF OUT: 0x0000EA08:sub_EA08
  0000EB49  3C19              mov     #1, AR1
  0000EB4B  4A02              b       loc_EB4F  ; XREF OUT: 0x0000EB4F:loc_EB4F
loc_EB4D:
  ; XREF IN: 0x0000EA6A(Code_Near_Jump)
  0000EB4D  3C09              mov     #0, AR1
loc_EB4F:
  ; XREF IN: 0x0000EA7C(Code_Near_Jump), 0x0000EA92(Code_Near_Jump), 0x0000EAA3(Code_Near_Jump), 0x0000EAB7(Code_Near_Jump), 0x0000EAC4(Code_Near_Jump), 0x0000EAE3(Code_Near_Jump), 0x0000EAF0(Code_Near_Jump), 0x0000EB4B(Code_Near_Jump)
  0000EB4F  3CFA              mov     #0Fh, AR2
  0000EB51  4016              add     #1, T2
  0000EB53  1264A4            cmpu    T2 < AR2, TC1
  0000EB56  21                || nop
  0000EB57  3C06              mov     #0, T2
  0000EB59  9EF4              xccpart !TC1
  0000EB5B  3C1A              mov     #1, AR2
  0000EB5D  1290A4            cmpu    AR1 == AR2, TC1
  0000EB60  21                || nop
  0000EB61  66E4              bcc     loc_EB70, TC1  ; XREF OUT: 0x0000EB70:loc_EB70
  0000EB63  A931002C0E        mov     *(#word_581C), AR1  ; XREF OUT: 0x0000581C:word_581C
  0000EB68  126C94            cmpu    T2 != AR1, TC1
  0000EB6B  21                || nop
  0000EB6C  6D64FEDE          bcc     loc_EA4E, TC1  ; XREF OUT: 0x0000EA4E:loc_EA4E
loc_EB70:
  ; XREF IN: 0x0000EB61(Code_Near_Jump)
  0000EB70  A931002C0F        mov     *(#word_581E), AR1  ; XREF OUT: 0x0000581E:word_581E
  0000EB75  9609              xcc     AR1 == #0
  0000EB77  C631002C0E        mov     T2, *(#word_581C)  ; XREF OUT: 0x0000581C:word_581C
  0000EB7C  9619              xcc     AR1 != #0
  0000EB7E  E63100002C0F      mov     #0, *(#word_581E)  ; XREF OUT: 0x0000581E:word_581E
loc_EB84:
  ; XREF IN: 0x0000EA33(Code_Near_Jump), 0x0000EA3C(Code_Near_Jump)
  0000EB84  4E02              aadd    #2, SP
  0000EB86  5062              pop     T2
  0000EB88  4804              ret
