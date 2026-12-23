; ============================================================================
; Function: sub_FFF4E4FC
; Address:  0xFFF4E4FC - 0xFFF4E555 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0A39C (sub_FFF0A281) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4E0D0 (sub_FFF4E0D0) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
; ============================================================================

sub_FFF4E4FC:
  ; XREF IN: 0xFFF0A39C(Code_Near_Call)
  FFF4E4FC  6E67              pushm   r6-r7
  FFF4E4FE  EF17              mov.l   r1, r7
  FFF4E500  053404FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4E504  050E05FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4E508  FBF2D7D50000      mov.l   #byte_D5D7, r15  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4E50E  59F506            movu.b  6[r15], r5
  FFF4E511  6606              mov.l   #0, r6
  FFF4E513  75257F            and     #7Fh, r5
  FFF4E516  755547            cmp     #47h, r5 ; 'G'
  FFF4E519  2128              bne.b   loc_FFF4E541  ; XREF OUT: 0xFFF4E541:loc_FFF4E541
  FFF4E51B  FB2218CDF9FF      mov.l   #unk_FFF9CD18, r2  ; XREF OUT: 0xFFF9CD18:unk_FFF9CD18
  FFF4E521  6683              mov.l   #8, r3
  FFF4E523  EF71              mov.l   r7, r1
  FFF4E525  05D6D002          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E529  6101              cmp     #0, r1
  FFF4E52B  2016              beq.b   loc_FFF4E541  ; XREF OUT: 0xFFF4E541:loc_FFF4E541
  FFF4E52D  FBF2D7D50000      mov.l   #byte_D5D7, r15  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4E533  59F506            movu.b  6[r15], r5
  FFF4E536  6616              mov.l   #1, r6
  FFF4E538  76258000          and     #80h, r5
  FFF4E53C  7855              bset    #5, r5
  FFF4E53E  C7F506            mov.b   r5, 6[r15]
loc_FFF4E541:
  ; XREF IN: 0xFFF4E519(Code_Near_Jump), 0xFFF4E52B(Code_Near_Jump)
  FFF4E541  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E547  EF72              mov.l   r7, r2
  FFF4E549  3987FB            bsr.w   sub_FFF4E0D0  ; XREF OUT: 0xFFF4E0D0:sub_FFF4E0D0
  FFF4E54C  05B309FF          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF4E550  EF61              mov.l   r6, r1
  FFF4E552  3F6702            rtsd    #8, r6-r7
