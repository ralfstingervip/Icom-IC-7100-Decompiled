; ============================================================================
; Function: sub_FFF2B285
; Address:  0xFFF2B285 - 0xFFF2B2C3 (size=62 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF2A5BA (sub_FFF2A5A1) [Code_Near_Call]
;   <- 0xFFF2A5DD (sub_FFF2A5A1) [Code_Near_Call]
;   <- 0xFFF2AEAD (sub_FFF2AE7B) [Code_Near_Call]
;   <- 0xFFF2B0DD (sub_FFF2B094) [Code_Near_Call]
;   <- 0xFFF2B10B (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B125 (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B147 (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B16C (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B1E4 (sub_FFF2B1CD) [Code_Near_Call]
;   <- 0xFFF2B22E (sub_FFF2B1FC) [Code_Near_Call]
;   <- 0xFFF2B2CE (sub_FFF2B2C3) [Code_Near_Jump]
;   <- 0xFFF3FA0E (sub_FFF3F9EA) [Code_Near_Call]
; ============================================================================

sub_FFF2B285:
  ; XREF IN: 0xFFF2A5BA(Code_Near_Call), 0xFFF2A5DD(Code_Near_Call), 0xFFF2AEAD(Code_Near_Call), 0xFFF2B0DD(Code_Near_Call), 0xFFF2B10B(Code_Near_Call), 0xFFF2B125(Code_Near_Call), 0xFFF2B147(Code_Near_Call), 0xFFF2B16C(Code_Near_Call), ... (+4)
  FFF2B285  5B22              movu.b  r2, r2
  FFF2B287  6603              mov.l   #0, r3
  FFF2B289  755264            cmp     #64h, r2 ; 'd'
  FFF2B28C  2816              bge.b   loc_FFF2B2A2  ; XREF OUT: 0xFFF2B2A2:loc_FFF2B2A2
  FFF2B28E  5B14              movu.b  r1, r4
  FFF2B290  7125FF            add     #-1, r2, r5
  FFF2B293  76146B22          mul     #226Bh, r4
  FFF2B297  751559            mul     #59h, r5 ; 'Y'
  FFF2B29A  4B54              add     r5, r4
  FFF2B29C  72359C05          add     #59Ch, r3, r5
  FFF2B2A0  2E1F              bra.b   loc_FFF2B2BF  ; XREF OUT: 0xFFF2B2BF:loc_FFF2B2BF
loc_FFF2B2A2:
  ; XREF IN: 0xFFF2B28C(Code_Near_Jump)
  FFF2B2A2  75526A            cmp     #6Ah, r2 ; 'j'
  FFF2B2A5  280F              bge.b   loc_FFF2B2B4  ; XREF OUT: 0xFFF2B2B4:loc_FFF2B2B4
  FFF2B2A7  71249C            add     #-64h, r2, r4
  FFF2B2AA  751459            mul     #59h, r4 ; 'Y'
  FFF2B2AD  7335B3B100        add     #0B1B3h, r3, r5
  FFF2B2B2  2E0D              bra.b   loc_FFF2B2BF  ; XREF OUT: 0xFFF2B2BF:loc_FFF2B2BF
loc_FFF2B2B4:
  ; XREF IN: 0xFFF2B2A5(Code_Near_Jump)
  FFF2B2B4  712496            add     #-6Ah, r2, r4
  FFF2B2B7  751459            mul     #59h, r4 ; 'Y'
  FFF2B2BA  7335C9B300        add     #0B3C9h, r3, r5
loc_FFF2B2BF:
  ; XREF IN: 0xFFF2B2A0(Code_Near_Jump), 0xFFF2B2B2(Code_Near_Jump)
  FFF2B2BF  FF2154            add     r5, r4, r1
  FFF2B2C2  02                rts
