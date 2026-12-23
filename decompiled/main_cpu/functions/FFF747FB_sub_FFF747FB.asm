; ============================================================================
; Function: sub_FFF747FB
; Address:  0xFFF747FB - 0xFFF74874 (size=121 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF748B3 (sub_FFF74874) [Code_Near_Call]
;   <- 0xFFF74AB3 (sub_FFF74A9C) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7736E (sub_FFF7736E) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
;   -> 0xFFF7704D (sub_FFF7704D) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
; ============================================================================

sub_FFF747FB:
  ; XREF IN: 0xFFF748B3(Code_Near_Call), 0xFFF74AB3(Code_Near_Call)
  FFF747FB  6E6B              pushm   r6-r11
  FFF747FD  ED191E            mov.l   78h[r1], r9
  FFF74800  F83600            mov.l   #0, [r3]
  FFF74803  ED9520            mov.l   80h[r9], r5
  FFF74806  7128FE            add     #-2, r2, r8
  FFF74809  FD6258            shll    r5, r8
  FFF7480C  EF4B              mov.l   r4, r11
  FFF7480E  06899824          add     90h[r9].l, r8
  FFF74812  6614              mov.l   #1, r4
  FFF74814  FD6254            shll    r5, r4
  FFF74817  7146FF            add     #-1, r4, r6
  FFF7481A  EF37              mov.l   r3, r7
  FFF7481C  EF1A              mov.l   r1, r10
  FFF7481E  2E4A              bra.b   loc_FFF74868  ; XREF OUT: 0xFFF74868:loc_FFF74868
loc_FFF74820:
  ; XREF IN: 0xFFF7486A(Code_Near_Jump)
  FFF74820  EC75              mov.l   [r7], r5
  FFF74822  6105              cmp     #0, r5
  FFF74824  200F              beq.b   loc_FFF74833  ; XREF OUT: 0xFFF74833:loc_FFF74833
  FFF74826  6602              mov.l   #0, r2
  FFF74828  EF71              mov.l   r7, r1
  FFF7482A  05442B00          bsr.a   sub_FFF7736E  ; XREF OUT: 0xFFF7736E:sub_FFF7736E
  FFF7482E  EF71              mov.l   r7, r1
  FFF74830  3936D8            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
loc_FFF74833:
  ; XREF IN: 0xFFF74824(Code_Near_Jump)
  FFF74833  7EA7              push.l  r7
  FFF74835  ED9422            mov.l   88h[r9], r4
  FFF74838  FF2268            add     r6, r8, r2
  FFF7483B  6663              mov.l   #6, r3
  FFF7483D  EFA1              mov.l   r10, r1
  FFF7483F  050E2800          bsr.a   sub_FFF7704D  ; XREF OUT: 0xFFF7704D:sub_FFF7704D
  FFF74843  6240              add     #4, sp
  FFF74845  6101              cmp     #0, r1
  FFF74847  17                beq.s   loc_FFF7484E  ; XREF OUT: 0xFFF7484E:loc_FFF7484E
  FFF74848  7601F3B9          cmp     #-460Dh, r1
  FFF7484C  2125              bne.b   loc_FFF74871  ; XREF OUT: 0xFFF74871:loc_FFF74871
loc_FFF7484E:
  ; XREF IN: 0xFFF74847(Code_Near_Jump)
  FFF7484E  EF71              mov.l   r7, r1
  FFF74850  05352B00          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF74854  A879              mov.l   4[r7], r1
  FFF74856  A8F3              mov.l   8[r7], r3
  FFF74858  6602              mov.l   #0, r2
  FFF7485A  7F88              sstr.b
  FFF7485C  FB2A0004          mov.l   #400h, r2
  FFF74860  EF71              mov.l   r7, r1
  FFF74862  053E2B00          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF74866  6016              sub     #1, r6
loc_FFF74868:
  ; XREF IN: 0xFFF7481E(Code_Near_Jump)
  FFF74868  6106              cmp     #0, r6
  FFF7486A  28B6              bge.b   loc_FFF74820  ; XREF OUT: 0xFFF74820:loc_FFF74820
  FFF7486C  E3B8              mov.l   r8, [r11]
  FFF7486E  ED9122            mov.l   88h[r9], r1
loc_FFF74871:
  ; XREF IN: 0xFFF7484C(Code_Near_Jump)
  FFF74871  3F6B06            rtsd    #18h, r6-r11
