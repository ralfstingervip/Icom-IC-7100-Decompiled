; ============================================================================
; Function: sub_FFF2E41D
; Address:  0xFFF2E41D - 0xFFF2E4F0 (size=211 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38D5E (sub_FFF38D5A) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF2DF2D (sub_FFF2DF2D) [Code_Near_Call]
;   -> 0xFFF4DF92 (sub_FFF4DF92) [Code_Near_Call]
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF2D26F (sub_FFF2D26F) [Code_Near_Call]
;   -> 0xFFF2D2CA (sub_FFF2D2CA) [Code_Near_Call]
;   -> 0xFFF2D4DC (sub_FFF2D4DC) [Code_Near_Call]
;   -> 0xFFF2DEE2 (sub_FFF2DEE2) [Code_Near_Call]
;   -> 0xFFF2D01A (sub_FFF2D01A) [Code_Near_Call]
; ============================================================================

sub_FFF2E41D:
  ; XREF IN: 0xFFF38D5E(Code_Near_Call)
  FFF2E41D  6040              sub     #4, sp
  FFF2E41F  390EFB            bsr.w   sub_FFF2DF2D  ; XREF OUT: 0xFFF2DF2D:sub_FFF2DF2D
  FFF2E422  7551C1            cmp     #-3Fh, r1
  FFF2E425  2112              bne.b   loc_FFF2E437  ; XREF OUT: 0xFFF2E437:loc_FFF2E437
  FFF2E427  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2E42D  5C35              movu.w  [r3], r5
  FFF2E42F  5B51              movu.b  r5, r1
  FFF2E431  0561FB01          bsr.a   sub_FFF4DF92  ; XREF OUT: 0xFFF4DF92:sub_FFF4DF92
  FFF2E435  6701              rtsd    #1
loc_FFF2E437:
  ; XREF IN: 0xFFF2E425(Code_Near_Jump)
  FFF2E437  7551CC            cmp     #-34h, r1
  FFF2E43A  2125              bne.b   loc_FFF2E45F  ; XREF OUT: 0xFFF2E45F:loc_FFF2E45F
  FFF2E43C  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E442  5C25              movu.w  [r2], r5
  FFF2E444  75552A            cmp     #2Ah, r5 ; '*'
  FFF2E447  210F              bne.b   loc_FFF2E456  ; XREF OUT: 0xFFF2E456:loc_FFF2E456
  FFF2E449  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2E44F  5C35              movu.w  [r3], r5
  FFF2E451  6215              add     #1, r5
  FFF2E453  C72532            mov.b   r5, 32h[r2]
loc_FFF2E456:
  ; XREF IN: 0xFFF2E447(Code_Near_Jump)
  FFF2E456  05E698FE          bsr.a   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF2E45A  3915EE            bsr.w   sub_FFF2D26F  ; XREF OUT: 0xFFF2D26F:sub_FFF2D26F
  FFF2E45D  6701              rtsd    #1
loc_FFF2E45F:
  ; XREF IN: 0xFFF2E43A(Code_Near_Jump)
  FFF2E45F  7551CD            cmp     #-33h, r1
  FFF2E462  2134              bne.b   loc_FFF2E496  ; XREF OUT: 0xFFF2E496:loc_FFF2E496
  FFF2E464  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E46A  5C25              movu.w  [r2], r5
  FFF2E46C  75552E            cmp     #2Eh, r5 ; '.'
  FFF2E46F  2122              bne.b   loc_FFF2E491  ; XREF OUT: 0xFFF2E491:loc_FFF2E491
  FFF2E471  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2E477  5C35              movu.w  [r3], r5
  FFF2E479  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2E47F  6215              add     #1, r5
  FFF2E481  593440            movu.b  40h[r3], r4
  FFF2E484  64F5              and     #0Fh, r5
  FFF2E486  7624C300          and     #0C3h, r4
  FFF2E48A  6C25              shll    #2, r5
  FFF2E48C  5754              or      r5, r4
  FFF2E48E  C73440            mov.b   r4, 40h[r3]
loc_FFF2E491:
  ; XREF IN: 0xFFF2E46F(Code_Near_Jump)
  FFF2E491  3939EE            bsr.w   sub_FFF2D2CA  ; XREF OUT: 0xFFF2D2CA:sub_FFF2D2CA
  FFF2E494  6701              rtsd    #1
loc_FFF2E496:
  ; XREF IN: 0xFFF2E462(Code_Near_Jump)
  FFF2E496  7551CE            cmp     #-32h, r1
  FFF2E499  211F              bne.b   loc_FFF2E4B8  ; XREF OUT: 0xFFF2E4B8:loc_FFF2E4B8
  FFF2E49B  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E4A1  5C25              movu.w  [r2], r5
  FFF2E4A3  755567            cmp     #67h, r5 ; 'g'
  FFF2E4A6  210D              bne.b   loc_FFF2E4B3  ; XREF OUT: 0xFFF2E4B3:loc_FFF2E4B3
  FFF2E4A8  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2E4AE  5C35              movu.w  [r3], r5
  FFF2E4B0  C72534            mov.b   r5, 34h[r2]
loc_FFF2E4B3:
  ; XREF IN: 0xFFF2E4A6(Code_Near_Jump)
  FFF2E4B3  3929F0            bsr.w   sub_FFF2D4DC  ; XREF OUT: 0xFFF2D4DC:sub_FFF2D4DC
  FFF2E4B6  6701              rtsd    #1
loc_FFF2E4B8:
  ; XREF IN: 0xFFF2E499(Code_Near_Jump)
  FFF2E4B8  7551C2            cmp     #-3Eh, r1
  FFF2E4BB  12                beq.s   loc_FFF2E4C5  ; XREF OUT: 0xFFF2E4C5:loc_FFF2E4C5
  FFF2E4BC  7551C3            cmp     #-3Dh, r1
  FFF2E4BF  16                beq.s   loc_FFF2E4C5  ; XREF OUT: 0xFFF2E4C5:loc_FFF2E4C5
  FFF2E4C0  7551C4            cmp     #-3Ch, r1
  FFF2E4C3  212B              bne.b   loc_FFF2E4EE  ; XREF OUT: 0xFFF2E4EE:loc_FFF2E4EE
loc_FFF2E4C5:
  ; XREF IN: 0xFFF2E4BB(Code_Near_Jump), 0xFFF2E4BF(Code_Near_Jump)
  FFF2E4C5  EF03              mov.l   sp, r3
  FFF2E4C7  6602              mov.l   #0, r2
  FFF2E4C9  3919FA            bsr.w   sub_FFF2DEE2  ; XREF OUT: 0xFFF2DEE2:sub_FFF2DEE2
  FFF2E4CC  5803              movu.b  4+var_4[sp], r3
  FFF2E4CE  755311            cmp     #11h, r3
  FFF2E4D1  201D              beq.b   loc_FFF2E4EE  ; XREF OUT: 0xFFF2E4EE:loc_FFF2E4EE
  FFF2E4D3  EF35              mov.l   r3, r5
  FFF2E4D5  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2E4DB  751524            mul     #24h, r5 ; '$'
  FFF2E4DE  4B54              add     r5, r4
  FFF2E4E0  EC41              mov.l   [r4], r1
  FFF2E4E2  B143              movu.b  4[r4], r3
  FFF2E4E4  754220            mov.l   #20h, r2 ; ' '
  FFF2E4E7  7F88              sstr.b
  FFF2E4E9  5801              movu.b  4+var_4[sp], r1
  FFF2E4EB  392FEB            bsr.w   sub_FFF2D01A  ; XREF OUT: 0xFFF2D01A:sub_FFF2D01A
loc_FFF2E4EE:
  ; XREF IN: 0xFFF2E4C3(Code_Near_Jump), 0xFFF2E4D1(Code_Near_Jump)
  FFF2E4EE  6701              rtsd    #1
