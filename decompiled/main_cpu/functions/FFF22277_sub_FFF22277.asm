; ============================================================================
; Function: sub_FFF22277
; Address:  0xFFF22277 - 0xFFF22294 (size=29 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF222FA (sub_FFF222FA) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF22277:
  ; XREF IN: 0xFFF22254(Data_Offset)
  FFF22277  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF2227D  5851              movu.b  [r5], r1
  FFF2227F  397B00            bsr.w   sub_FFF222FA  ; XREF OUT: 0xFFF222FA:sub_FFF222FA
  FFF22282  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22288  B94D              movu.w  0Ah[r4], r5
  FFF2228A  6165              cmp     #6, r5
  FFF2228C  1D                bne.s   loc_FFF22291  ; XREF OUT: 0xFFF22291:loc_FFF22291
  FFF2228D  05E29C01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF22291:
  ; XREF IN: 0xFFF2228C(Code_Near_Jump)
  FFF22291  6601              mov.l   #0, r1
  FFF22293  02                rts
