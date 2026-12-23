; ============================================================================
; Function: sub_FFF4E4AB
; Address:  0xFFF4E4AB - 0xFFF4E4FC (size=81 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0A3A3 (sub_FFF0A281) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4E096 (sub_FFF4E096) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
; ============================================================================

sub_FFF4E4AB:
  ; XREF IN: 0xFFF0A3A3(Code_Near_Call)
  FFF4E4AB  6E67              pushm   r6-r7
  FFF4E4AD  EF16              mov.l   r1, r6
  FFF4E4AF  058504FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4E4B3  055F05FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4E4B7  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E4BD  EF62              mov.l   r6, r2
  FFF4E4BF  39D7FB            bsr.w   sub_FFF4E096  ; XREF OUT: 0xFFF4E096:sub_FFF4E096
  FFF4E4C2  B1ED              movu.b  7[r6], r5
  FFF4E4C4  6607              mov.l   #0, r7
  FFF4E4C6  755547            cmp     #47h, r5 ; 'G'
  FFF4E4C9  212A              bne.b   loc_FFF4E4F3  ; XREF OUT: 0xFFF4E4F3:loc_FFF4E4F3
  FFF4E4CB  FB2220CDF9FF      mov.l   #unk_FFF9CD20, r2  ; XREF OUT: 0xFFF9CD20:unk_FFF9CD20
  FFF4E4D1  FB12DED50000      mov.l   #byte_D5DE, r1  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4E4D7  6673              mov.l   #7, r3
  FFF4E4D9  0522D102          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4E4DD  6101              cmp     #0, r1
  FFF4E4DF  2014              beq.b   loc_FFF4E4F3  ; XREF OUT: 0xFFF4E4F3:loc_FFF4E4F3
  FFF4E4E1  FB32D7D50000      mov.l   #byte_D5D7, r3  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4E4E7  B1B5              movu.b  6[r3], r5
  FFF4E4E9  6617              mov.l   #1, r7
  FFF4E4EB  76258000          and     #80h, r5
  FFF4E4EF  7855              bset    #5, r5
  FFF4E4F1  81B5              mov.b   r5, 6[r3]
loc_FFF4E4F3:
  ; XREF IN: 0xFFF4E4C9(Code_Near_Jump), 0xFFF4E4DF(Code_Near_Jump)
  FFF4E4F3  050C0AFF          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF4E4F7  EF71              mov.l   r7, r1
  FFF4E4F9  3F6702            rtsd    #8, r6-r7
