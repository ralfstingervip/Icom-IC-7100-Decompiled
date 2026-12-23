; ============================================================================
; Function: sub_FFF31820
; Address:  0xFFF31820 - 0xFFF3185E (size=62 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
;   -> 0xFFF5146C (sub_FFF5146C) [Code_Near_Call]
; ============================================================================

sub_FFF31820:
  ; XREF IN: 0xFFF81AFC(Data_Offset)
  FFF31820  39A3CE            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF31823  0549FC01          bsr.a   sub_FFF5146C  ; XREF OUT: 0xFFF5146C:sub_FFF5146C
  FFF31827  6211              add     #1, r1
  FFF31829  5B14              movu.b  r1, r4
  FFF3182B  66A1              mov.l   #0Ah, r1
  FFF3182D  EF45              mov.l   r4, r5
  FFF3182F  FC2315            div     r1, r5
  FFF31832  715330            add     #30h, r5, r3 ; '0'
  FFF31835  EF45              mov.l   r4, r5
  FFF31837  FC2315            div     r1, r5
  FFF3183A  4F15              mul     r1, r5
  FFF3183C  FB22FBB10000      mov.l   #byte_B1FB, r2  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF31842  4354              sub     r5, r4
  FFF31844  C323              mov.b   r3, [r2]
  FFF31846  714430            add     #30h, r4, r4 ; '0'
  FFF31849  5B33              movu.b  r3, r3
  FFF3184B  802C              mov.b   r4, 1[r2]
  FFF3184D  755330            cmp     #30h, r3 ; '0'
  FFF31850  1C                bne.s   loc_FFF31854  ; XREF OUT: 0xFFF31854:loc_FFF31854
  FFF31851  F8240F            mov.b   #0Fh, [r2]
loc_FFF31854:
  ; XREF IN: 0xFFF31850(Code_Near_Jump)
  FFF31854  B02D              movu.b  1[r2], r5
  FFF31856  755530            cmp     #30h, r5 ; '0'
  FFF31859  1C                bne.s   loc_FFF3185D  ; XREF OUT: 0xFFF3185D:loc_FFF3185D
  FFF3185A  3C210F            mov.b   #0Fh, 1[r2]
loc_FFF3185D:
  ; XREF IN: 0xFFF31859(Code_Near_Jump)
  FFF3185D  02                rts
