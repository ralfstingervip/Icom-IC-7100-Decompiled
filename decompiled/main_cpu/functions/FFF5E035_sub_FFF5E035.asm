; ============================================================================
; Function: sub_FFF5E035
; Address:  0xFFF5E035 - 0xFFF5E064 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6D6 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF6149E (sub_FFF6149E) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9EF95: 'C:\\IC-7100'
; ============================================================================

sub_FFF5E035:
  ; XREF IN: 0xFFF5F6D6(Code_Near_Call)
  FFF5E035  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E03B  EC51              mov.l   [r5], r1
  FFF5E03D  39C833            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5E040  754244            mov.l   #44h, r2 ; 'D'
  FFF5E043  391BEF            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5E046  FB121C150000      mov.l   #byte_151C, r1  ; XREF OUT: 0x0000151C:byte_151C
  FFF5E04C  39AEED            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5E04F  FB221C150000      mov.l   #byte_151C, r2  ; XREF OUT: 0x0000151C:byte_151C
  FFF5E055  FB1295EFF9FF      mov.l   #aCIc7100_0, r1; "C:\\IC-7100"  ; XREF OUT: 0xFFF9EF95:aCIc7100_0
  FFF5E05B  394334            bsr.w   sub_FFF6149E  ; XREF OUT: 0xFFF6149E:sub_FFF6149E
  FFF5E05E  754244            mov.l   #44h, r2 ; 'D'
  FFF5E061  38FDEE            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
