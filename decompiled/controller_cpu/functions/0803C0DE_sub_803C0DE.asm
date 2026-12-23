; ============================================================================
; Function: sub_803C0DE
; Address:  0x0803C0DE - 0x0803C10E (size=48 bytes, chunks=1)
; Callers (33):
;   <- 0x080346EA (sub_80343B4) [Code_Near_Call]
;   <- 0x08034D2C (sub_80348F4) [Code_Near_Call]
;   <- 0x080352BA (sub_803520E) [Code_Near_Call]
;   <- 0x08035338 (sub_803520E) [Code_Near_Call]
;   <- 0x08035350 (sub_803520E) [Code_Near_Call]
;   <- 0x08035424 (sub_803520E) [Code_Near_Call]
;   <- 0x080354CA (sub_803520E) [Code_Near_Call]
;   <- 0x080354E0 (sub_803520E) [Code_Near_Call]
;   <- 0x08035586 (sub_803520E) [Code_Near_Call]
;   <- 0x080355D8 (sub_803520E) [Code_Near_Call]
;   <- 0x08035794 (sub_803520E) [Code_Near_Call]
;   <- 0x0803583A (sub_803520E) [Code_Near_Call]
;   <- 0x08035850 (sub_803520E) [Code_Near_Call]
;   <- 0x080358F6 (sub_803520E) [Code_Near_Call]
;   <- 0x0803590C (sub_803520E) [Code_Near_Call]
;   <- 0x0803597C (sub_803520E) [Code_Near_Call]
;   <- 0x08035ADA (sub_803520E) [Code_Near_Call]
;   <- 0x08036380 (sub_8036142) [Code_Near_Call]
;   <- 0x080365F6 (sub_8036142) [Code_Near_Call]
;   <- 0x08036678 (sub_8036142) [Code_Near_Call]
;   <- 0x0803668E (sub_8036142) [Code_Near_Call]
;   <- 0x08036710 (sub_8036142) [Code_Near_Call]
;   <- 0x080368C4 (sub_8036142) [Code_Near_Call]
;   <- 0x08037742 (sub_8036142) [Code_Near_Call]
;   <- 0x080387C6 (sub_8036142) [Code_Near_Call]
;   <- 0x08039016 (sub_8036142) [Code_Near_Call]
;   <- 0x080396F2 (sub_8036142) [Code_Near_Call]
;   <- 0x08039C88 (sub_8036142) [Code_Near_Call]
;   <- 0x0803A0DE (sub_8039EB0) [Code_Near_Call]
;   <- 0x08059136 (sub_8058FD8) [Code_Near_Call]
;   <- 0x0805A00E (sub_8059DDC) [Code_Near_Call]
;   <- 0x0805C80A (sub_805C622) [Code_Near_Call]
;   <- 0x0805D4EC (sub_805CF54) [Code_Near_Call]
; Callees (1):
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
; ============================================================================

sub_803C0DE:
  ; XREF IN: 0x080346EA(Code_Near_Call), 0x08034D2C(Code_Near_Call), 0x080352BA(Code_Near_Call), 0x08035338(Code_Near_Call), 0x08035350(Code_Near_Call), 0x08035424(Code_Near_Call), 0x080354CA(Code_Near_Call), 0x080354E0(Code_Near_Call), ... (+25)
  0803C0DE  70B5              PUSH    {R4-R6,LR}
  0803C0E0  84B0              SUB     SP, SP, #0x10
  0803C0E2  089E              LDR     R6, [SP,#0x20+arg_0]
  0803C0E4  099D              LDR     R5, [SP,#0x20+arg_4]
  0803C0E6  0A9C              LDR     R4, [SP,#0x20+arg_8]
  0803C0E8  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803C0EC  8DF80910          STRB.W  R1, [SP,#0x20+var_17]
  0803C0F0  8DF80A20          STRB.W  R2, [SP,#0x20+var_16]
  0803C0F4  8DF80B30          STRB.W  R3, [SP,#0x20+var_15]
  0803C0F8  0396              STR     R6, [SP,#0x20+var_14]
  0803C0FA  0194              STR     R4, [SP,#0x20+var_1C]
  0803C0FC  0095              STR     R5, [SP,#0x20+var_20]
  0803C0FE  03AB              ADD     R3, SP, #0x20+var_14
  0803C100  0022              MOVS    R2, #0
  0803C102  2A21              MOVS    R1, #0x2A ; '*'
  0803C104  02A8              ADD     R0, SP, #0x20+var_18
  0803C106  FEF7C8FC          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803C10A  04B0              ADD     SP, SP, #0x10
  0803C10C  70BD              POP     {R4-R6,PC}
