; ============================================================================
; Function: sub_803C078
; Address:  0x0803C078 - 0x0803C09A (size=34 bytes, chunks=1)
; Callers (84):
;   <- 0x080339BC (sub_8033990) [Code_Near_Call]
;   <- 0x080339E2 (sub_8033990) [Code_Near_Call]
;   <- 0x08033A56 (sub_8033990) [Code_Near_Call]
;   <- 0x08033AB6 (sub_8033990) [Code_Near_Call]
;   <- 0x08033ACE (sub_8033990) [Code_Near_Call]
;   <- 0x08033AF0 (sub_8033990) [Code_Near_Call]
;   <- 0x08033B16 (sub_8033990) [Code_Near_Call]
;   <- 0x08033BA8 (sub_8033990) [Code_Near_Call]
;   <- 0x08033BCC (sub_8033990) [Code_Near_Call]
;   <- 0x08033BEE (sub_8033990) [Code_Near_Call]
;   <- 0x08033C02 (sub_8033990) [Code_Near_Call]
;   <- 0x08033C22 (sub_8033990) [Code_Near_Call]
;   <- 0x08033D5E (sub_8033990) [Code_Near_Call]
;   <- 0x08033D80 (sub_8033990) [Code_Near_Call]
;   <- 0x08033DA0 (sub_8033990) [Code_Near_Call]
;   <- 0x08033DC4 (sub_8033990) [Code_Near_Call]
;   <- 0x08033DD8 (sub_8033990) [Code_Near_Call]
;   <- 0x08033DF4 (sub_8033990) [Code_Near_Call]
;   <- 0x08033E08 (sub_8033990) [Code_Near_Call]
;   <- 0x08033E1C (sub_8033990) [Code_Near_Call]
;   <- 0x08033E40 (sub_8033990) [Code_Near_Call]
;   <- 0x08033E54 (sub_8033990) [Code_Near_Call]
;   <- 0x08033E68 (sub_8033990) [Code_Near_Call]
;   <- 0x08033E8C (sub_8033990) [Code_Near_Call]
;   <- 0x08033EE4 (sub_8033990) [Code_Near_Call]
;   <- 0x08033F08 (sub_8033990) [Code_Near_Call]
;   <- 0x08033F2C (sub_8033990) [Code_Near_Call]
;   <- 0x08034066 (sub_8034050) [Code_Near_Call]
;   <- 0x0803408A (sub_8034050) [Code_Near_Call]
;   <- 0x08034138 (sub_8034050) [Code_Near_Call]
;   <- 0x08034160 (sub_8034050) [Code_Near_Call]
;   <- 0x080341C0 (sub_8034050) [Code_Near_Call]
;   <- 0x080341D2 (sub_8034050) [Code_Near_Call]
;   <- 0x080341F2 (sub_8034050) [Code_Near_Call]
;   <- 0x08034216 (sub_8034050) [Code_Near_Call]
;   <- 0x08034278 (sub_8034050) [Code_Near_Call]
;   <- 0x0803428C (sub_8034050) [Code_Near_Call]
;   <- 0x080342AE (sub_8034050) [Code_Near_Call]
;   <- 0x080342C0 (sub_8034050) [Code_Near_Call]
;   <- 0x0803430A (sub_8034050) [Code_Near_Call]
;   <- 0x0803432E (sub_8034050) [Code_Near_Call]
;   <- 0x08034342 (sub_8034050) [Code_Near_Call]
;   <- 0x08034356 (sub_8034050) [Code_Near_Call]
;   <- 0x0803436A (sub_8034050) [Code_Near_Call]
;   <- 0x080345C6 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034C7A (sub_80348F4) [Code_Near_Call]
;   <- 0x08034C8E (sub_80348F4) [Code_Near_Call]
;   <- 0x08037346 (sub_8036142) [Code_Near_Call]
;   <- 0x08037D6C (sub_8036142) [Code_Near_Call]
;   <- 0x08037D7C (sub_8036142) [Code_Near_Call]
;   ... (34 more callers)
; Callees (1):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
; ============================================================================

sub_803C078:
  ; XREF IN: 0x080339BC(Code_Near_Call), 0x080339E2(Code_Near_Call), 0x08033A56(Code_Near_Call), 0x08033AB6(Code_Near_Call), 0x08033ACE(Code_Near_Call), 0x08033AF0(Code_Near_Call), 0x08033B16(Code_Near_Call), 0x08033BA8(Code_Near_Call), ... (+76)
  0803C078  00B5              PUSH    {LR}
  0803C07A  83B0              SUB     SP, SP, #0xC
  0803C07C  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  0803C080  8DF80110          STRB.W  R1, [SP,#0x10+var_F]
  0803C084  0020              MOVS    R0, #0
  0803C086  ADF80200          STRH.W  R0, [SP,#0x10+var_E]
  0803C08A  0192              STR     R2, [SP,#0x10+var_C]
  0803C08C  1A46              MOV     R2, R3
  0803C08E  01A9              ADD     R1, SP, #0x10+var_C
  0803C090  00A8              ADD     R0, SP, #0x10+var_10
  0803C092  FEF75AFB          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803C096  03B0              ADD     SP, SP, #0xC
  0803C098  00BD              POP     {PC}
