; ============================================================================
; Function: sub_80400F0
; Address:  0x080400F0 - 0x08040120 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0x080388CE (sub_8036142) [Code_Near_Call]
; Callees (3):
;   -> 0x0803FD7C (sub_803FD7C) [Code_Near_Jump]
;   -> 0x0803F890 (sub_803F890) [Code_Near_Jump]
;   -> 0x0803F45C (sub_803F45C) [Code_Near_Call]
; ============================================================================

sub_80400F0:
  ; XREF IN: 0x080388CE(Code_Near_Call)
  080400F0  38B5              PUSH    {R3-R5,LR}
  080400F2  0446              MOV     R4, R0
  080400F4  0846              MOV     R0, R1
  080400F6  1546              MOV     R5, R2
  080400F8  1A46              MOV     R2, R3
  080400FA  049B              LDR     R3, [SP,#0x10+arg_0]
  080400FC  0599              LDR     R1, [SP,#0x10+arg_4]
  080400FE  1CB1              CBZ     R4, loc_8040108  ; XREF OUT: 0x08040108:loc_8040108
  08040100  022C              CMP     R4, #2
  08040102  08D0              BEQ     loc_8040116  ; XREF OUT: 0x08040116:loc_8040116
  08040104  03D3              BCC     loc_804010E  ; XREF OUT: 0x0804010E:loc_804010E
  08040106  31BD              POP     {R0,R4,R5,PC}
loc_8040108:
  ; XREF IN: 0x080400FE(Code_Near_Jump)
  08040108  BDE83440          POP.W   {R2,R4,R5,LR}
  0804010C  36E6              B       sub_803FD7C  ; XREF OUT: 0x0803FD7C:sub_803FD7C
loc_804010E:
  ; XREF IN: 0x08040104(Code_Near_Jump)
  0804010E  BDE83440          POP.W   {R2,R4,R5,LR}
  08040112  FFF7BDBB          B.W     sub_803F890  ; XREF OUT: 0x0803F890:sub_803F890
loc_8040116:
  ; XREF IN: 0x08040102(Code_Near_Jump)
  08040116  0091              STR     R1, [SP,#0x10+var_10]
  08040118  2946              MOV     R1, R5
  0804011A  FFF79FF9          BL      sub_803F45C  ; XREF OUT: 0x0803F45C:sub_803F45C
  0804011E  31BD              POP     {R0,R4,R5,PC}
