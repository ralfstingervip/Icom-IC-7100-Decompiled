; ============================================================================
; Function: sub_FFF56CAC
; Address:  0xFFF56CAC - 0xFFF56CD2 (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4B86D (sub_FFF380FB) [Code_Near_Call]
;   <- 0xFFF56C9C (sub_FFF56BF2) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5A5F7 (sub_FFF5A5F7) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
;   -> 0xFFF4C9B8 (sub_FFF4C9B8) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF3D55A (sub_FFF3D55A) [Code_Near_Call]
; ============================================================================

sub_FFF56CAC:
  ; XREF IN: 0xFFF4B86D(Code_Near_Call), 0xFFF56C9C(Code_Near_Call)
  FFF56CAC  6E67              pushm   r6-r7
  FFF56CAE  EF17              mov.l   r1, r7
  FFF56CB0  EF26              mov.l   r2, r6
  FFF56CB2  05453900          bsr.a   sub_FFF5A5F7  ; XREF OUT: 0xFFF5A5F7:sub_FFF5A5F7
  FFF56CB6  053483FE          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
  FFF56CBA  05FE5CFF          bsr.a   sub_FFF4C9B8  ; XREF OUT: 0xFFF4C9B8:sub_FFF4C9B8
  FFF56CBE  6611              mov.l   #1, r1
  FFF56CC0  5B66              movu.b  r6, r6
  FFF56CC2  05C5D8FB          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF56CC6  6106              cmp     #0, r6
  FFF56CC8  17                beq.s   loc_FFF56CCF  ; XREF OUT: 0xFFF56CCF:loc_FFF56CCF
  FFF56CC9  EF71              mov.l   r7, r1
  FFF56CCB  058F68FE          bsr.a   sub_FFF3D55A  ; XREF OUT: 0xFFF3D55A:sub_FFF3D55A
loc_FFF56CCF:
  ; XREF IN: 0xFFF56CC8(Code_Near_Jump)
  FFF56CCF  3F6702            rtsd    #8, r6-r7
