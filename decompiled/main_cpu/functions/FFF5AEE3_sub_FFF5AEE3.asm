; ============================================================================
; Function: sub_FFF5AEE3
; Address:  0xFFF5AEE3 - 0xFFF5AF1B (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF535EB (sub_FFF535CF) [Code_Near_Call]
;   <- 0xFFF57120 (sub_FFF570FC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF5AEE3:
  ; XREF IN: 0xFFF535EB(Code_Near_Call), 0xFFF57120(Code_Near_Call)
  FFF5AEE3  7EA6              push.l  r6
  FFF5AEE5  6080              sub     #8, sp
  FFF5AEE7  5B11              movu.b  r1, r1
  FFF5AEE9  FB32ECEB0000      mov.l   #byte_EBEC, r3  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AEEF  6606              mov.l   #0, r6
  FFF5AEF1  4431              cmp     [r3], r1
  FFF5AEF3  2823              bge.b   loc_FFF5AF16  ; XREF OUT: 0xFFF5AF16:loc_FFF5AF16
  FFF5AEF5  FB4244CF0000      mov.l   #byte_CF44, r4  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF5AEFB  FEC145            movu.b  [r1, r4], r5
  FFF5AEFE  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF5AF04  6375              mul     #7, r5
  FFF5AF06  4B52              add     r5, r2
  FFF5AF08  EF01              mov.l   sp, r1
  FFF5AF0A  0563CCFF          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF5AF0E  5805              movu.b  8+var_8[sp], r5
  FFF5AF10  75552F            cmp     #2Fh, r5 ; '/'
  FFF5AF13  1B                bne.s   loc_FFF5AF16  ; XREF OUT: 0xFFF5AF16:loc_FFF5AF16
  FFF5AF14  6616              mov.l   #1, r6
loc_FFF5AF16:
  ; XREF IN: 0xFFF5AEF3(Code_Near_Jump), 0xFFF5AF13(Code_Near_Jump)
  FFF5AF16  EF61              mov.l   r6, r1
  FFF5AF18  3F6603            rtsd    #0Ch, r6-r6
