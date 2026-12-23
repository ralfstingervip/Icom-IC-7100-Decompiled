; ============================================================================
; Function: sub_FFF7A7C5
; Address:  0xFFF7A7C5 - 0xFFF7A894 (size=207 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A4C5 (sub_FFF7A315) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A7AD (sub_FFF7A7AD) [Code_Near_Call]
; ============================================================================

sub_FFF7A7C5:
  ; XREF IN: 0xFFF7A4C5(Code_Near_Call)
  FFF7A7C5  6E6A              pushm   r6-r10
  FFF7A7C7  EF27              mov.l   r2, r7
  FFF7A7C9  EF1A              mov.l   r1, r10
  FFF7A7CB  6608              mov.l   #0, r8
  FFF7A7CD  EF2F              mov.l   r2, r15
  FFF7A7CF  6649              mov.l   #4, r9
loc_FFF7A7D1:
  ; XREF IN: 0xFFF7A832(Code_Near_Jump)
  FFF7A7D1  58F5              movu.b  [r15], r5
  FFF7A7D3  6105              cmp     #0, r5
  FFF7A7D5  200D              beq.b   loc_FFF7A7E2  ; XREF OUT: 0xFFF7A7E2:loc_FFF7A7E2
  FFF7A7D7  EF85              mov.l   r8, r5
  FFF7A7D9  6218              add     #1, r8
  FFF7A7DB  6105              cmp     #0, r5
  FFF7A7DD  2B05              ble.b   loc_FFF7A7E2  ; XREF OUT: 0xFFF7A7E2:loc_FFF7A7E2
  FFF7A7DF  38A400            bra.w   loc_FFF7A883  ; XREF OUT: 0xFFF7A883:loc_FFF7A883
loc_FFF7A7E2:
  ; XREF IN: 0xFFF7A7D5(Code_Near_Jump), 0xFFF7A7DD(Code_Near_Jump)
  FFF7A7E2  59F501            movu.b  1[r15], r5
  FFF7A7E5  6105              cmp     #0, r5
  FFF7A7E7  2046              beq.b   loc_FFF7A82D  ; XREF OUT: 0xFFF7A82D:loc_FFF7A82D
  FFF7A7E9  59F103            movu.b  3[r15], r1
  FFF7A7EC  FD78C1C000        tst     #0C0h, r1
  FFF7A7F1  3B9200            bne.w   loc_FFF7A883  ; XREF OUT: 0xFFF7A883:loc_FFF7A883
  FFF7A7F4  59F407            movu.b  7[r15], r4
  FFF7A7F7  FD78C4C000        tst     #0C0h, r4
  FFF7A7FC  3B8700            bne.w   loc_FFF7A883  ; XREF OUT: 0xFFF7A883:loc_FFF7A883
  FFF7A7FF  5DF302            movu.w  4[r15], r3
  FFF7A802  FD78C300FC        tst     #-400h, r3
  FFF7A807  217C              bne.b   loc_FFF7A883  ; XREF OUT: 0xFFF7A883:loc_FFF7A883
  FFF7A809  5DF204            movu.w  8[r15], r2
  FFF7A80C  FD78C200FC        tst     #-400h, r2
  FFF7A811  2172              bne.b   loc_FFF7A883  ; XREF OUT: 0xFFF7A883:loc_FFF7A883
  FFF7A813  59F502            movu.b  2[r15], r5
  FFF7A816  6CE3              shll    #0Eh, r3
  FFF7A818  6C65              shll    #6, r5
  FFF7A81A  5751              or      r5, r1
  FFF7A81C  59F506            movu.b  6[r15], r5
  FFF7A81F  6CE2              shll    #0Eh, r2
  FFF7A821  6C65              shll    #6, r5
  FFF7A823  5754              or      r5, r4
  FFF7A825  5731              or      r3, r1
  FFF7A827  5724              or      r2, r4
  FFF7A829  4741              cmp     r4, r1
  FFF7A82B  2458              bgtu.b  loc_FFF7A883  ; XREF OUT: 0xFFF7A883:loc_FFF7A883
loc_FFF7A82D:
  ; XREF IN: 0xFFF7A7E7(Code_Near_Jump)
  FFF7A82D  71FF14            add     #14h, r15, r15
  FFF7A830  6019              sub     #1, r9
  FFF7A832  219F              bne.b   loc_FFF7A7D1  ; XREF OUT: 0xFFF7A7D1:loc_FFF7A7D1
  FFF7A834  72AABE01          add     #1BEh, r10, r10
  FFF7A838  EFA6              mov.l   r10, r6
  FFF7A83A  6648              mov.l   #4, r8
loc_FFF7A83C:
  ; XREF IN: 0xFFF7A880(Code_Near_Jump)
  FFF7A83C  C076              mov.b   [r7], [r6]
  FFF7A83E  C5760104          mov.b   1[r7], 4[r6]
  FFF7A842  717202            add     #2, r7, r2
  FFF7A845  716101            add     #1, r6, r1
  FFF7A848  3965FF            bsr.w   sub_FFF7A7AD  ; XREF OUT: 0xFFF7A7AD:sub_FFF7A7AD
  FFF7A84B  717206            add     #6, r7, r2
  FFF7A84E  716105            add     #5, r6, r1
  FFF7A851  395CFF            bsr.w   sub_FFF7A7AD  ; XREF OUT: 0xFFF7A7AD:sub_FFF7A7AD
  FFF7A854  A8FB              mov.l   0Ch[r7], r3
  FFF7A856  8263              mov.b   r3, 8[r6]
  FFF7A858  FD8835            shlr    #8, r3, r5
  FFF7A85B  FD9034            shlr    #10h, r3, r4
  FFF7A85E  6983              shlr    #18h, r3
  FFF7A860  826D              mov.b   r5, 9[r6]
  FFF7A862  82E4              mov.b   r4, 0Ah[r6]
  FFF7A864  82EB              mov.b   r3, 0Bh[r6]
  FFF7A866  A975              mov.l   10h[r7], r5
  FFF7A868  717714            add     #14h, r7, r7
  FFF7A86B  8365              mov.b   r5, 0Ch[r6]
  FFF7A86D  FD8854            shlr    #8, r5, r4
  FFF7A870  FD9053            shlr    #10h, r5, r3
  FFF7A873  6985              shlr    #18h, r5
  FFF7A875  836C              mov.b   r4, 0Dh[r6]
  FFF7A877  83E3              mov.b   r3, 0Eh[r6]
  FFF7A879  83ED              mov.b   r5, 0Fh[r6]
  FFF7A87B  716610            add     #10h, r6, r6
  FFF7A87E  6018              sub     #1, r8
  FFF7A880  21BC              bne.b   loc_FFF7A83C  ; XREF OUT: 0xFFF7A83C:loc_FFF7A83C
  FFF7A882  08                bra.s   loc_FFF7A88A  ; XREF OUT: 0xFFF7A88A:loc_FFF7A88A
loc_FFF7A883:
  ; XREF IN: 0xFFF7A7DF(Code_Near_Jump), 0xFFF7A7F1(Code_Near_Jump), 0xFFF7A7FC(Code_Near_Jump), 0xFFF7A807(Code_Near_Jump), 0xFFF7A811(Code_Near_Jump), 0xFFF7A82B(Code_Near_Jump)
  FFF7A883  FB1AEAB9          mov.l   #-4616h, r1
  FFF7A887  3F6A05            rtsd    #14h, r6-r10
loc_FFF7A88A:
  ; XREF IN: 0xFFF7A882(Code_Near_Jump)
  FFF7A88A  F9A920AA55        mov.w   #55AAh, 40h[r10]
  FFF7A88F  6601              mov.l   #0, r1
  FFF7A891  3F6A05            rtsd    #14h, r6-r10
