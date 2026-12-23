; ============================================================================
; Function: sub_FFF3AAAF
; Address:  0xFFF3AAAF - 0xFFF3AADC (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3A506 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF424EE (sub_FFF423C3) [Code_Near_Call]
; ============================================================================

sub_FFF3AAAF:
  ; XREF IN: 0xFFF3A506(Code_Near_Call), 0xFFF424EE(Code_Near_Call)
  FFF3AAAF  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3AAB5  5A544201          movu.b  142h[r5], r4
  FFF3AAB9  FB32B8CCF8FF      mov.l   #unk_FFF8CCB8, r3  ; XREF OUT: 0xFFF8CCB8:unk_FFF8CCB8
  FFF3AABF  FED435            movu.w  [r4, r3], r5
  FFF3AAC2  6601              mov.l   #0, r1
  FFF3AAC4  7705FFFF00        cmp     #0FFFFh, r5
  FFF3AAC9  2012              beq.b   loc_FFF3AADB  ; XREF OUT: 0xFFF3AADB:loc_FFF3AADB
  FFF3AACB  FB326FDA0000      mov.l   #byte_DA6F, r3  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF3AAD1  5834              movu.b  [r3], r4
  FFF3AAD3  5B55              movu.b  r5, r5
  FFF3AAD5  4754              cmp     r5, r4
  FFF3AAD7  2904              blt.b   loc_FFF3AADB  ; XREF OUT: 0xFFF3AADB:loc_FFF3AADB
  FFF3AAD9  6611              mov.l   #1, r1
loc_FFF3AADB:
  ; XREF IN: 0xFFF3AAC9(Code_Near_Jump), 0xFFF3AAD7(Code_Near_Jump)
  FFF3AADB  02                rts
