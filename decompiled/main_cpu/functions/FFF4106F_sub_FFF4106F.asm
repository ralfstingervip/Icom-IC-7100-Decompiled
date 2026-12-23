; ============================================================================
; Function: sub_FFF4106F
; Address:  0xFFF4106F - 0xFFF410A8 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40D92 (sub_FFF40D67) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CC40: 'o\\J@'
; ============================================================================

sub_FFF4106F:
  ; XREF IN: 0xFFF40D92(Code_Near_Call)
  FFF4106F  FB3236370000      mov.l   #byte_3736, r3  ; XREF OUT: 0x00003736:byte_3736
  FFF41075  B93D              movu.w  0Ah[r3], r5
  FFF41077  CF14              mov.b   r1, r4
  FFF41079  9A32              mov.w   10h[r3], r2
  FFF4107B  FF3145            mul     r4, r5, r1
  FFF4107E  B9B4              movu.w  0Ch[r3], r4
  FFF41080  FF3524            mul     r2, r4, r5
  FFF41083  6C15              shll    #1, r5
  FFF41085  4B51              add     r5, r1
  FFF41087  9A3D              mov.w   12h[r3], r5
  FFF41089  B5B4              movu.b  16h[r3], r4
  FFF4108B  06CD3507          mul     0Eh[r3].uw, r5
  FFF4108F  923A              mov.w   r2, 12h[r3]
  FFF41091  FB2240CCF9FF      mov.l   #unk_FFF9CC40, r2  ; XREF OUT: 0xFFF9CC40:unk_FFF9CC40
  FFF41097  4351              sub     r5, r1
  FFF41099  FEC425            movu.b  [r4, r2], r5
  FFF4109C  6B01              shar    #10h, r1
  FFF4109E  9231              mov.w   r1, 10h[r3]
  FFF410A0  FC2351            div     r5, r1
  FFF410A3  7E21              abs     r1
  FFF410A5  5B11              movu.b  r1, r1
  FFF410A7  02                rts
