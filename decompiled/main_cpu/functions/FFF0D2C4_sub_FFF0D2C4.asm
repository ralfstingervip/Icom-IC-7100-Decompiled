; ============================================================================
; Function: sub_FFF0D2C4
; Address:  0xFFF0D2C4 - 0xFFF0D2E8 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D01F (sub_FFF0CFC1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF98242: 'Icom Inc.\t\t'
; ============================================================================

sub_FFF0D2C4:
  ; XREF IN: 0xFFF0D01F(Code_Near_Call)
  FFF0D2C4  7EA6              push.l  r6
  FFF0D2C6  FB224282F9FF      mov.l   #aIcomInc_0, r2; "Icom Inc.\t\t"  ; XREF OUT: 0xFFF98242:aIcomInc_0
  FFF0D2CC  6693              mov.l   #9, r3
  FFF0D2CE  EF16              mov.l   r1, r6
  FFF0D2D0  7F8F              smovf
  FFF0D2D2  6296              add     #9, r6
  FFF0D2D4  FB2280030000      mov.l   #byte_380, r2  ; XREF OUT: 0x00000380:byte_380
  FFF0D2DA  6613              mov.l   #1, r3
  FFF0D2DC  EF61              mov.l   r6, r1
  FFF0D2DE  05F4D900          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF0D2E2  716102            add     #2, r6, r1
  FFF0D2E5  3F6601            rtsd    #4, r6-r6
