; ============================================================================
; Function: sub_FFF5F3B9
; Address:  0xFFF5F3B9 - 0xFFF5F3E3 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F736 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6167E (sub_FFF6167E) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
; ============================================================================

sub_FFF5F3B9:
  ; XREF IN: 0xFFF5F736(Code_Near_Call)
  FFF5F3B9  6080              sub     #8, sp
  FFF5F3BB  FB3245F0F9FF      mov.l   #aSd0_2, r3; "sd0"  ; XREF OUT: 0xFFF9F045:aSd0_2
  FFF5F3C1  E030              mov.l   [r3], 8+var_8[sp]
  FFF5F3C3  EF01              mov.l   sp, r1
  FFF5F3C5  6602              mov.l   #0, r2
  FFF5F3C7  39B722            bsr.w   sub_FFF6167E  ; XREF OUT: 0xFFF6167E:sub_FFF6167E
  FFF5F3CA  754244            mov.l   #44h, r2 ; 'D'
  FFF5F3CD  3991DB            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F3D0  6101              cmp     #0, r1
  FFF5F3D2  200F              beq.b   loc_FFF5F3E1  ; XREF OUT: 0xFFF5F3E1:loc_FFF5F3E1
  FFF5F3D4  EF01              mov.l   sp, r1
  FFF5F3D6  6612              mov.l   #1, r2
  FFF5F3D8  39A622            bsr.w   sub_FFF6167E  ; XREF OUT: 0xFFF6167E:sub_FFF6167E
  FFF5F3DB  754244            mov.l   #44h, r2 ; 'D'
  FFF5F3DE  3980DB            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
loc_FFF5F3E1:
  ; XREF IN: 0xFFF5F3D2(Code_Near_Jump)
  FFF5F3E1  6702              rtsd    #2
