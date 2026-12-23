; ============================================================================
; Function: sub_FFF2CC47
; Address:  0xFFF2CC47 - 0xFFF2CCA2 (size=91 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2CCFE (sub_FFF2CCBC) [Code_Near_Call]
;   <- 0xFFF2CD29 (sub_FFF2CCBC) [Code_Near_Call]
;   <- 0xFFF2CD36 (sub_FFF2CCBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF1B4E3 (sub_FFF1B4E3) [Code_Near_Call]
; ============================================================================

sub_FFF2CC47:
  ; XREF IN: 0xFFF2CCFE(Code_Near_Call), 0xFFF2CD29(Code_Near_Call), 0xFFF2CD36(Code_Near_Call)
  FFF2CC47  6E68              pushm   r6-r8
  FFF2CC49  5B27              movu.b  r2, r7
  FFF2CC4B  EF18              mov.l   r1, r8
  FFF2CC4D  5B36              movu.b  r3, r6
  FFF2CC4F  5B44              movu.b  r4, r4
  FFF2CC51  6127              cmp     #2, r7
  FFF2CC53  212D              bne.b   loc_FFF2CC80  ; XREF OUT: 0xFFF2CC80:loc_FFF2CC80
  FFF2CC55  75431D            mov.l   #1Dh, r3
  FFF2CC58  6612              mov.l   #1, r2
  FFF2CC5A  EF61              mov.l   r6, r1
  FFF2CC5C  050DE1FE          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF2CC60  EF16              mov.l   r1, r6
  FFF2CC62  75511D            cmp     #1Dh, r1
  FFF2CC65  2138              bne.b   loc_FFF2CC9D  ; XREF OUT: 0xFFF2CC9D:loc_FFF2CC9D
  FFF2CC67  5B88              movu.b  r8, r8
  FFF2CC69  EF63              mov.l   r6, r3
  FFF2CC6B  EF72              mov.l   r7, r2
  FFF2CC6D  7281D007          add     #7D0h, r8, r1
  FFF2CC71  0572E8FE          bsr.a   sub_FFF1B4E3  ; XREF OUT: 0xFFF1B4E3:sub_FFF1B4E3
  FFF2CC75  5B11              movu.b  r1, r1
  FFF2CC77  6101              cmp     #0, r1
  FFF2CC79  2124              bne.b   loc_FFF2CC9D  ; XREF OUT: 0xFFF2CC9D:loc_FFF2CC9D
  FFF2CC7B  75461C            mov.l   #1Ch, r6
  FFF2CC7E  2E1F              bra.b   loc_FFF2CC9D  ; XREF OUT: 0xFFF2CC9D:loc_FFF2CC9D
loc_FFF2CC80:
  ; XREF IN: 0xFFF2CC53(Code_Near_Jump)
  FFF2CC80  6147              cmp     #4, r7
  FFF2CC82  12                beq.s   loc_FFF2CC8C  ; XREF OUT: 0xFFF2CC8C:loc_FFF2CC8C
  FFF2CC83  6167              cmp     #6, r7
  FFF2CC85  17                beq.s   loc_FFF2CC8C  ; XREF OUT: 0xFFF2CC8C:loc_FFF2CC8C
  FFF2CC86  6197              cmp     #9, r7
  FFF2CC88  14                beq.s   loc_FFF2CC8C  ; XREF OUT: 0xFFF2CC8C:loc_FFF2CC8C
  FFF2CC89  61B7              cmp     #0Bh, r7
  FFF2CC8B  1D                bne.s   loc_FFF2CC90  ; XREF OUT: 0xFFF2CC90:loc_FFF2CC90
loc_FFF2CC8C:
  ; XREF IN: 0xFFF2CC82(Code_Near_Jump), 0xFFF2CC85(Code_Near_Jump), 0xFFF2CC88(Code_Near_Jump)
  FFF2CC8C  75431E            mov.l   #1Eh, r3
  FFF2CC8F  0C                bra.s   loc_FFF2CC93  ; XREF OUT: 0xFFF2CC93:loc_FFF2CC93
loc_FFF2CC90:
  ; XREF IN: 0xFFF2CC8B(Code_Near_Jump)
  FFF2CC90  75431F            mov.l   #1Fh, r3
loc_FFF2CC93:
  ; XREF IN: 0xFFF2CC8F(Code_Near_Jump)
  FFF2CC93  6612              mov.l   #1, r2
  FFF2CC95  EF61              mov.l   r6, r1
  FFF2CC97  05D2E0FE          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF2CC9B  EF16              mov.l   r1, r6
loc_FFF2CC9D:
  ; XREF IN: 0xFFF2CC65(Code_Near_Jump), 0xFFF2CC79(Code_Near_Jump), 0xFFF2CC7E(Code_Near_Jump)
  FFF2CC9D  EF61              mov.l   r6, r1
  FFF2CC9F  3F6803            rtsd    #0Ch, r6-r8
