; ============================================================================
; Function: sub_FFF4B46E
; Address:  0xFFF4B46E - 0xFFF4B522 (size=180 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF38581 (sub_FFF38574) [Code_Near_Call]
;   <- 0xFFF385A9 (sub_FFF3859C) [Code_Near_Call]
;   <- 0xFFF3B637 (sub_FFF3B62C) [Code_Near_Jump]
;   <- 0xFFF4B34A (sub_FFF3B62C) [Code_Near_Call]
;   <- 0xFFF4B395 (sub_FFF4B361) [Code_Near_Call]
;   <- 0xFFF4B6F3 (sub_FFF4B6D7) [Code_Near_Jump]
;   <- 0xFFF4B703 (sub_FFF4B6F6) [Code_Near_Jump]
;   <- 0xFFF57ECC (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF57F20 (sub_FFF57EA9) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF59FCD (sub_FFF59FCD) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF4F836 (sub_FFF4F836) [Code_Near_Call]
; ============================================================================

sub_FFF4B46E:
  ; XREF IN: 0xFFF38581(Code_Near_Call), 0xFFF385A9(Code_Near_Call), 0xFFF3B637(Code_Near_Jump), 0xFFF4B34A(Code_Near_Call), 0xFFF4B395(Code_Near_Call), 0xFFF4B6F3(Code_Near_Jump), 0xFFF4B703(Code_Near_Jump), 0xFFF57ECC(Code_Near_Call), ... (+1)
  FFF4B46E  0543EB00          bsr.a   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF4B472  6101              cmp     #0, r1
  FFF4B474  13                beq.s   loc_FFF4B477  ; XREF OUT: 0xFFF4B477:loc_FFF4B477
  FFF4B475  6011              sub     #1, r1
loc_FFF4B477:
  ; XREF IN: 0xFFF4B474(Code_Near_Jump)
  FFF4B477  FB521AD60000      mov.l   #byte_D61A, r5  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B47D  5854              movu.b  [r5], r4
  FFF4B47F  5B11              movu.b  r1, r1
  FFF4B481  FC1714            min     r1, r4
  FFF4B484  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4B48A  C354              mov.b   r4, [r5]
  FFF4B48C  B93D              movu.w  0Ah[r3], r5
  FFF4B48E  75558B            cmp     #-75h, r5
  FFF4B491  3B8800            bne.w   loc_FFF4B519  ; XREF OUT: 0xFFF4B519:loc_FFF4B519
  FFF4B494  6040              sub     #4, sp
  FFF4B496  6605              mov.l   #0, r5
  FFF4B498  C304              mov.b   r4, 4+var_4[sp]
  FFF4B49A  7EA5              push.l  r5
  FFF4B49C  FB42E8340000      mov.l   #byte_34E8, r4  ; XREF OUT: 0x000034E8:byte_34E8
  FFF4B4A2  FB32D4340000      mov.l   #byte_34D4, r3  ; XREF OUT: 0x000034D4:byte_34D4
  FFF4B4A8  FB22A2340000      mov.l   #byte_34A2, r2  ; XREF OUT: 0x000034A2:byte_34A2
  FFF4B4AE  FB12A6340000      mov.l   #byte_34A6, r1  ; XREF OUT: 0x000034A6:byte_34A6
  FFF4B4B4  0519EB00          bsr.a   sub_FFF59FCD  ; XREF OUT: 0xFFF59FCD:sub_FFF59FCD
  FFF4B4B8  6240              add     #4, sp
  FFF4B4BA  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF4B4C0  DC55              mov.w   [r5], r5
  FFF4B4C2  FBF2A6340000      mov.l   #byte_34A6, r15  ; XREF OUT: 0x000034A6:byte_34A6
  FFF4B4C8  6355              mul     #5, r5
  FFF4B4CA  71F22B            add     #2Bh, r15, r2 ; '+'
  FFF4B4CD  71F128            add     #28h, r15, r1 ; '('
  FFF4B4D0  D305              mov.w   r5, 4+var_4[sp]
  FFF4B4D2  EF24              mov.l   r2, r4
  FFF4B4D4  EF13              mov.l   r1, r3
  FFF4B4D6  05261701          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF4B4DA  6240              add     #4, sp
  FFF4B4DC  6601              mov.l   #0, r1
  FFF4B4DE  057BD2FD          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF4B4E2  05544300          bsr.a   sub_FFF4F836  ; XREF OUT: 0xFFF4F836:sub_FFF4F836
  FFF4B4E6  FB421DD60000      mov.l   #byte_D61D, r4  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF4B4EC  594548            movu.b  48h[r4], r5
  FFF4B4EF  7635F000          or      #0F0h, r5
  FFF4B4F3  C74548            mov.b   r5, 48h[r4]
  FFF4B4F6  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF4B4FC  7544FF            mov.l   #-1, r4
  FFF4B4FF  C354              mov.b   r4, [r5]
  FFF4B501  FB522FD60000      mov.l   #byte_D62F, r5  ; XREF OUT: 0x0000D62F:byte_D62F
  FFF4B507  C354              mov.b   r4, [r5]
  FFF4B509  FB5241D60000      mov.l   #byte_D641, r5  ; XREF OUT: 0x0000D641:byte_D641
  FFF4B50F  C354              mov.b   r4, [r5]
  FFF4B511  FB5253D60000      mov.l   #byte_D653, r5  ; XREF OUT: 0x0000D653:byte_D653
  FFF4B517  C354              mov.b   r4, [r5]
loc_FFF4B519:
  ; XREF IN: 0xFFF4B491(Code_Near_Jump)
  FFF4B519  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4B51F  F054              bset    #4, [r5].b
  FFF4B521  02                rts
