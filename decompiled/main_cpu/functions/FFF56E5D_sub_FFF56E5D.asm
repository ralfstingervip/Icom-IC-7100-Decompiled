; ============================================================================
; Function: sub_FFF56E5D
; Address:  0xFFF56E5D - 0xFFF56E91 (size=52 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF565FF (sub_FFF565B0) [Code_Near_Call]
;   <- 0xFFF567ED (sub_FFF5677A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56AAE (sub_FFF56AAE) [Code_Near_Call]
; ============================================================================

sub_FFF56E5D:
  ; XREF IN: 0xFFF565FF(Code_Near_Call), 0xFFF567ED(Code_Near_Call)
  FFF56E5D  6E6A              pushm   r6-r10
  FFF56E5F  6607              mov.l   #0, r7
  FFF56E61  EF78              mov.l   r7, r8
  FFF56E63  EF76              mov.l   r7, r6
  FFF56E65  5B29              movu.b  r2, r9
  FFF56E67  5B1A              movu.b  r1, r10
  FFF56E69  2E13              bra.b   loc_FFF56E7C  ; XREF OUT: 0xFFF56E7C:loc_FFF56E7C
loc_FFF56E6B:
  ; XREF IN: 0xFFF56E80(Code_Near_Jump)
  FFF56E6B  EF61              mov.l   r6, r1
  FFF56E6D  3941FC            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF56E70  6101              cmp     #0, r1
  FFF56E72  13                beq.s   loc_FFF56E75  ; XREF OUT: 0xFFF56E75:loc_FFF56E75
  FFF56E73  6217              add     #1, r7
loc_FFF56E75:
  ; XREF IN: 0xFFF56E72(Code_Near_Jump)
  FFF56E75  47A6              cmp     r10, r6
  FFF56E77  1B                bne.s   loc_FFF56E7A  ; XREF OUT: 0xFFF56E7A:loc_FFF56E7A
  FFF56E78  EF78              mov.l   r7, r8
loc_FFF56E7A:
  ; XREF IN: 0xFFF56E77(Code_Near_Jump)
  FFF56E7A  6216              add     #1, r6
loc_FFF56E7C:
  ; XREF IN: 0xFFF56E69(Code_Near_Jump)
  FFF56E7C  5B66              movu.b  r6, r6
  FFF56E7E  4796              cmp     r9, r6
  FFF56E80  2BEB              ble.b   loc_FFF56E6B  ; XREF OUT: 0xFFF56E6B:loc_FFF56E6B
  FFF56E82  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56E88  C7486F            mov.b   r8, 6Fh[r4]
  FFF56E8B  C74770            mov.b   r7, 70h[r4]
  FFF56E8E  3F6A05            rtsd    #14h, r6-r10
