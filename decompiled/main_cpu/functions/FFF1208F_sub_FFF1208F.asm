; ============================================================================
; Function: sub_FFF1208F
; Address:  0xFFF1208F - 0xFFF12145 (size=182 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11E2A (sub_FFF11D3E) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF4F9AE (sub_FFF4F9AE) [Code_Near_Call]
;   -> 0xFFF5AE5E (sub_FFF5AE5E) [Code_Near_Call]
;   -> 0xFFF4D361 (sub_FFF4D361) [Code_Near_Call]
;   -> 0xFFF4E0DF (sub_FFF4E0DF) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF28039 (sub_FFF28039) [Code_Near_Call]
;   -> 0xFFF12323 (sub_FFF12323) [Code_Near_Call]
; ============================================================================

sub_FFF1208F:
  ; XREF IN: 0xFFF11E2A(Code_Near_Call)
  FFF1208F  7EA6              push.l  r6
  FFF12091  7100E8            add     #-18h, sp, sp
  FFF12094  754612            mov.l   #12h, r6
  FFF12097  EF01              mov.l   sp, r1
  FFF12099  EF63              mov.l   r6, r3
  FFF1209B  754220            mov.l   #20h, r2 ; ' '
  FFF1209E  7F88              sstr.b
  FFF120A0  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF120A6  F5542C            btst    #4, 2Ch[r5].b
  FFF120A9  3A9900            beq.w   loc_FFF12142  ; XREF OUT: 0xFFF12142:loc_FFF12142
  FFF120AC  0502D903          bsr.a   sub_FFF4F9AE  ; XREF OUT: 0xFFF4F9AE:sub_FFF4F9AE
  FFF120B0  A109              mov.l   r1, 18h+var_4[sp]
  FFF120B2  B504              movu.b  18h+var_4[sp], r4
  FFF120B4  6104              cmp     #0, r4
  FFF120B6  3A8C00            beq.w   loc_FFF12142  ; XREF OUT: 0xFFF12142:loc_FFF12142
  FFF120B9  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF120BF  F15C2C            bclr    #4, 2Ch[r5].b
  FFF120C2  6114              cmp     #1, r4
  FFF120C4  2117              bne.b   loc_FFF120DB  ; XREF OUT: 0xFFF120DB:loc_FFF120DB
  FFF120C6  EF01              mov.l   sp, r1
  FFF120C8  EF63              mov.l   r6, r3
  FFF120CA  754220            mov.l   #20h, r2 ; ' '
  FFF120CD  7F88              sstr.b
  FFF120CF  BA8D              movu.w  18h+var_2[sp], r5
  FFF120D1  EF01              mov.l   sp, r1
  FFF120D3  5B52              movu.b  r5, r2
  FFF120D5  05898D04          bsr.a   sub_FFF5AE5E  ; XREF OUT: 0xFFF5AE5E:sub_FFF5AE5E
  FFF120D9  2E25              bra.b   loc_FFF120FE  ; XREF OUT: 0xFFF120FE:loc_FFF120FE
loc_FFF120DB:
  ; XREF IN: 0xFFF120C4(Code_Near_Jump)
  FFF120DB  6124              cmp     #2, r4
  FFF120DD  2165              bne.b   loc_FFF12142  ; XREF OUT: 0xFFF12142:loc_FFF12142
  FFF120DF  EF01              mov.l   sp, r1
  FFF120E1  EF63              mov.l   r6, r3
  FFF120E3  754220            mov.l   #20h, r2 ; ' '
  FFF120E6  7F88              sstr.b
  FFF120E8  BA8A              movu.w  18h+var_2[sp], r2
  FFF120EA  EF01              mov.l   sp, r1
  FFF120EC  0575B203          bsr.a   sub_FFF4D361  ; XREF OUT: 0xFFF4D361:sub_FFF4D361
  FFF120F0  B50D              movu.b  18h+var_3[sp], r5
  FFF120F2  6105              cmp     #0, r5
  FFF120F4  12                beq.s   loc_FFF120FE  ; XREF OUT: 0xFFF120FE:loc_FFF120FE
  FFF120F5  EF01              mov.l   sp, r1
  FFF120F7  754212            mov.l   #12h, r2
  FFF120FA  05E5BF03          bsr.a   sub_FFF4E0DF  ; XREF OUT: 0xFFF4E0DF:sub_FFF4E0DF
loc_FFF120FE:
  ; XREF IN: 0xFFF120D9(Code_Near_Jump), 0xFFF120F4(Code_Near_Jump)
  FFF120FE  05239D01          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF12102  EF13              mov.l   r1, r3
  FFF12104  EF01              mov.l   sp, r1
  FFF12106  754212            mov.l   #12h, r2
  FFF12109  057E9200          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF1210D  711600            add     #0, r1, r6
  FFF12110  201B              beq.b   loc_FFF1212B  ; XREF OUT: 0xFFF1212B:loc_FFF1212B
  FFF12112  EF02              mov.l   sp, r2
  FFF12114  FB124D2C0000      mov.l   #byte_2C4D, r1  ; XREF OUT: 0x00002C4D:byte_2C4D
  FFF1211A  EF63              mov.l   r6, r3
  FFF1211C  051D5F01          bsr.a   sub_FFF28039  ; XREF OUT: 0xFFF28039:sub_FFF28039
  FFF12120  6226              add     #2, r6
  FFF12122  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12128  C7462B            mov.b   r6, 2Bh[r4]
loc_FFF1212B:
  ; XREF IN: 0xFFF12110(Code_Near_Jump)
  FFF1212B  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12131  B0C5              movu.b  2[r4], r5
  FFF12133  6155              cmp     #5, r5
  FFF12135  210D              bne.b   loc_FFF12142  ; XREF OUT: 0xFFF12142:loc_FFF12142
  FFF12137  39EC01            bsr.w   sub_FFF12323  ; XREF OUT: 0xFFF12323:sub_FFF12323
  FFF1213A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF12140  F054              bset    #4, [r5].b
loc_FFF12142:
  ; XREF IN: 0xFFF120A9(Code_Near_Jump), 0xFFF120B6(Code_Near_Jump), 0xFFF120DD(Code_Near_Jump), 0xFFF12135(Code_Near_Jump)
  FFF12142  3F6607            rtsd    #1Ch, r6-r6
