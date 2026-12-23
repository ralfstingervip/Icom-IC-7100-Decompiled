; ============================================================================
; Function: sub_FFF4B2A8
; Address:  0xFFF4B2A8 - 0xFFF4B324 (size=124 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A3A4 (sub_FFF4A2C6) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF54E59 (sub_FFF54E59) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF4B2A8:
  ; XREF IN: 0xFFF4A3A4(Code_Near_Call)
  FFF4B2A8  6E67              pushm   r6-r7
  FFF4B2AA  6040              sub     #4, sp
  FFF4B2AC  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4B2B2  5945F6            movu.b  0F6h[r4], r5
  FFF4B2B5  EF17              mov.l   r1, r7
  FFF4B2B7  6606              mov.l   #0, r6
  FFF4B2B9  6105              cmp     #0, r5
  FFF4B2BB  2064              beq.b   loc_FFF4B31F  ; XREF OUT: 0xFFF4B31F:loc_FFF4B31F
  FFF4B2BD  5B22              movu.b  r2, r2
  FFF4B2BF  6102              cmp     #0, r2
  FFF4B2C1  10                beq.s   loc_FFF4B2C9  ; XREF OUT: 0xFFF4B2C9:loc_FFF4B2C9
  FFF4B2C2  05979B00          bsr.a   sub_FFF54E59  ; XREF OUT: 0xFFF54E59:sub_FFF54E59
  FFF4B2C6  EF12              mov.l   r1, r2
  FFF4B2C8  09                bra.s   loc_FFF4B2D1  ; XREF OUT: 0xFFF4B2D1:loc_FFF4B2D1
loc_FFF4B2C9:
  ; XREF IN: 0xFFF4B2C1(Code_Near_Jump)
  FFF4B2C9  FB42FC0B0000      mov.l   #byte_BFC, r4  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF4B2CF  AA4A              mov.l   24h[r4], r2
loc_FFF4B2D1:
  ; XREF IN: 0xFFF4B2C8(Code_Near_Jump)
  FFF4B2D1  7402FFFFFF7F      cmp     #7FFFFFFFh, r2
  FFF4B2D7  2048              beq.b   loc_FFF4B31F  ; XREF OUT: 0xFFF4B31F:loc_FFF4B31F
  FFF4B2D9  754441            mov.l   #41h, r4 ; 'A'
  FFF4B2DC  FD2074            mov.b   r4, [r7+]
  FFF4B2DF  75443D            mov.l   #3Dh, r4 ; '='
  FFF4B2E2  6606              mov.l   #0, r6
  FFF4B2E4  FB5E3F420F        mov.l   #byte_F423F, r5  ; XREF OUT: 0x000F423F:byte_F423F
  FFF4B2E9  FD2074            mov.b   r4, [r7+]
  FFF4B2EC  6102              cmp     #0, r2
  FFF4B2EE  280B              bge.b   loc_FFF4B2F9  ; XREF OUT: 0xFFF4B2F9:loc_FFF4B2F9
  FFF4B2F0  6616              mov.l   #1, r6
  FFF4B2F2  7E12              neg     r2
  FFF4B2F4  FB5E9F8601        mov.l   #byte_1869F, r5  ; XREF OUT: 0x0001869F:byte_1869F
loc_FFF4B2F9:
  ; XREF IN: 0xFFF4B2EE(Code_Near_Jump)
  FFF4B2F9  6252              add     #5, r2
  FFF4B2FB  FD74820A          div     #0Ah, r2
  FFF4B2FF  4752              cmp     r5, r2
  FFF4B301  2504              bleu.b  loc_FFF4B305  ; XREF OUT: 0xFFF4B305:loc_FFF4B305
  FFF4B303  EF52              mov.l   r5, r2
loc_FFF4B305:
  ; XREF IN: 0xFFF4B301(Code_Near_Jump)
  FFF4B305  EF01              mov.l   sp, r1
  FFF4B307  6633              mov.l   #3, r3
  FFF4B309  0501F7FC          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF4B30D  EF02              mov.l   sp, r2
  FFF4B30F  6633              mov.l   #3, r3
  FFF4B311  EF71              mov.l   r7, r1
  FFF4B313  05BFF9FC          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF4B317  6106              cmp     #0, r6
  FFF4B319  14                beq.s   loc_FFF4B31D  ; XREF OUT: 0xFFF4B31D:loc_FFF4B31D
  FFF4B31A  F8742D            mov.b   #2Dh, [r7] ; '-'
loc_FFF4B31D:
  ; XREF IN: 0xFFF4B319(Code_Near_Jump)
  FFF4B31D  6686              mov.l   #8, r6
loc_FFF4B31F:
  ; XREF IN: 0xFFF4B2BB(Code_Near_Jump), 0xFFF4B2D7(Code_Near_Jump)
  FFF4B31F  EF61              mov.l   r6, r1
  FFF4B321  3F6703            rtsd    #0Ch, r6-r7
