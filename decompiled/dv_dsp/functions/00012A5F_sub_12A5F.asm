; ============================================================================
; Function: sub_12A5F
; Address:  0x00012A5F - 0x00012AEA (size=139 bytes, chunks=1)
; Callers (3):
;   <- 0x00014B7A (sub_14B17) [Code_Near_Call]
;   <- 0x00014C49 (sub_14B17) [Code_Near_Call]
;   <- 0x00014CBC (sub_14B17) [Code_Near_Call]
; Callees (4):
;   -> 0x0000A6DF (sub_A6DF) [Code_Near_Call]
;   -> 0x000126D3 (sub_126D3) [Code_Near_Call]
;   -> 0x00011F4C (sub_11F4C) [Code_Near_Call]
;   -> 0x0001219D (sub_1219D) [Code_Near_Call]
; ============================================================================

sub_12A5F:
  ; XREF IN: 0x00014B7A(Code_Near_Call), 0x00014C49(Code_Near_Call), 0x00014CBC(Code_Near_Call)
  00012A5F  50D5              pshboth XAR5
  00012A61  4EFE              aadd    #-2, SP
  00012A63  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012A65  904A              mov     XSP, XAR2
  00012A67  9048              mov     XSP, XAR0
  00012A69  EC319E004FCE      amar    *(#word_9F9C), XAR1  ; XREF OUT: 0x00009F9C:word_9F9C
  00012A6F  76006458          mov     #64h, T1
  00012A73  EC31DE018000      amar    *(#word_30000), XAR5  ; XREF OUT: 0x00030000:word_30000
  00012A79  ECA1BE            amar    *AR5, XAR3
  00012A7C  B46F0086          amar    *+AR3(#86h)
  00012A80  B443              amar    *AR2+
  00012A82  3D14              || mov #1, T0
  00012A84  6C00A6DF          call    sub_A6DF  ; XREF OUT: 0x0000A6DF:sub_A6DF
  00012A88  A931018CAC        mov     *(#word_31958), AR1  ; XREF OUT: 0x00031958:word_31958
  00012A8D  04194D            bcc     loc_12ADD, AR1 != #0  ; XREF OUT: 0x00012ADD:loc_12ADD
  00012A90  E63106018CAC      mov     #6, *(#word_31958)  ; XREF OUT: 0x00031958:word_31958
  00012A96  A002              mov     IFR0, AC0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012A98  10053D            sfts    AC0, #-3
  00012A9B  C002              mov     AC0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012A9D  9049              mov     XSP, XAR1
  00012A9F  EC318E0052AD      amar    *(#word_A55A), XAR0  ; XREF OUT: 0x0000A55A:word_A55A
  00012AA5  ECA1AE            amar    *AR5, XAR2
  00012AA8  3D25              || mov #2, T1
  00012AAA  B44F01D0          amar    *+AR2(#1D0h)
  00012AAE  B423              amar    *AR1+
  00012AB0  2304              || mov AC0, T0
  00012AB2  08FC1E            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  00012AB5  F9020208          mov     IFR0 << #2, AC0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012AB9  2204              mov     AC0, T0
  00012ABB  3D15              || mov #1, T1
  00012ABD  08F48C            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012AC0  C402              mov     T0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012AC2  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  00012AC7  040913            bcc     loc_12ADD, AR1 == #0  ; XREF OUT: 0x00012ADD:loc_12ADD
  00012ACA  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00012ACF  6609              bcc     loc_12ADD, AR1 == #0  ; XREF OUT: 0x00012ADD:loc_12ADD
  00012AD1  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  00012AD6  6299              bcc     loc_12ADD, AR1 != #0  ; XREF OUT: 0x00012ADD:loc_12ADD
  00012AD8  A402              mov     IFR0, T0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012ADA  08F6C0            call    sub_1219D  ; XREF OUT: 0x0001219D:sub_1219D
loc_12ADD:
  ; XREF IN: 0x00012A8D(Code_Near_Jump), 0x00012AC7(Code_Near_Jump), 0x00012ACF(Code_Near_Jump), 0x00012AD6(Code_Near_Jump)
  00012ADD  F731FFFF018CAC    add     #-1, *(#word_31958)  ; XREF OUT: 0x00031958:word_31958
  00012AE4  4E02              aadd    #2, SP
  00012AE6  50D4              popboth XAR5
  00012AE8  4804              ret
