; ============================================================================
; Function: sub_FFF11C5D
; Address:  0xFFF11C5D - 0xFFF11D35 (size=216 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11B1D (sub_FFF11A7B) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF44606 (sub_FFF44606) [Code_Near_Call]
;   -> 0xFFF4E033 (sub_FFF4E033) [Code_Near_Call]
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF4F8D1 (sub_FFF4F8D1) [Code_Near_Call]
;   -> 0xFFF4F9E4 (sub_FFF4F9E4) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF28039 (sub_FFF28039) [Code_Near_Call]
;   -> 0xFFF2800A (sub_FFF2800A) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
; ============================================================================

sub_FFF11C5D:
  ; XREF IN: 0xFFF11B1D(Code_Near_Call)
  FFF11C5D  6E68              pushm   r6-r8
  FFF11C5F  7100EC            add     #-14h, sp, sp
  FFF11C62  FB62362C0000      mov.l   #byte_2C36, r6  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11C68  F16E89            bclr    #6, 89h[r6].b
  FFF11C6B  FB729C2C0000      mov.l   #byte_2C9C, r7  ; XREF OUT: 0x00002C9C:byte_2C9C
  FFF11C71  EF71              mov.l   r7, r1
  FFF11C73  66D3              mov.l   #0Dh, r3
  FFF11C75  754220            mov.l   #20h, r2 ; ' '
  FFF11C78  7F88              sstr.b
  FFF11C7A  FB12AA2C0000      mov.l   #byte_2CAA, r1  ; XREF OUT: 0x00002CAA:byte_2CAA
  FFF11C80  754314            mov.l   #14h, r3
  FFF11C83  754220            mov.l   #20h, r2 ; ' '
  FFF11C86  7F88              sstr.b
  FFF11C88  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF11C8E  59457C            movu.b  7Ch[r4], r5
  FFF11C91  EF68              mov.l   r6, r8
  FFF11C93  F9648800          mov.b   #0, 88h[r6]
  FFF11C97  6115              cmp     #1, r5
  FFF11C99  217D              bne.b   loc_FFF11D16  ; XREF OUT: 0xFFF11D16:loc_FFF11D16
  FFF11C9B  F16F89            bclr    #7, 89h[r6].b
  FFF11C9E  05402903          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF11CA2  6101              cmp     #0, r1
  FFF11CA4  11                beq.s   loc_FFF11CAD  ; XREF OUT: 0xFFF11CAD:loc_FFF11CAD
  FFF11CA5  EF71              mov.l   r7, r1
  FFF11CA7  055F2903          bsr.a   sub_FFF44606  ; XREF OUT: 0xFFF44606:sub_FFF44606
  FFF11CAB  2E21              bra.b   loc_FFF11CCC  ; XREF OUT: 0xFFF11CCC:loc_FFF11CCC
loc_FFF11CAD:
  ; XREF IN: 0xFFF11CA4(Code_Near_Jump)
  FFF11CAD  EF71              mov.l   r7, r1
  FFF11CAF  0584C303          bsr.a   sub_FFF4E033  ; XREF OUT: 0xFFF4E033:sub_FFF4E033
  FFF11CB3  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF11CB9  5A45B105          movu.b  5B1h[r4], r5
  FFF11CBD  6105              cmp     #0, r5
  FFF11CBF  2168              bne.b   loc_FFF11D27  ; XREF OUT: 0xFFF11D27:loc_FFF11D27
  FFF11CC1  051ADD03          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF11CC5  E301              mov.l   r1, 14h+var_14[sp]
  FFF11CC7  5805              movu.b  14h+var_14[sp], r5
  FFF11CC9  6105              cmp     #0, r5
  FFF11CCB  1A                bne.s   loc_FFF11CD5  ; XREF OUT: 0xFFF11CD5:loc_FFF11CD5
loc_FFF11CCC:
  ; XREF IN: 0xFFF11CAB(Code_Near_Jump)
  FFF11CCC  F16689            bset    #6, 89h[r6].b
  FFF11CCF  0502DC03          bsr.a   sub_FFF4F8D1  ; XREF OUT: 0xFFF4F8D1:sub_FFF4F8D1
  FFF11CD3  2E54              bra.b   loc_FFF11D27  ; XREF OUT: 0xFFF11D27:loc_FFF11D27
loc_FFF11CD5:
  ; XREF IN: 0xFFF11CCB(Code_Near_Jump)
  FFF11CD5  6135              cmp     #3, r5
  FFF11CD7  2050              beq.b   loc_FFF11D27  ; XREF OUT: 0xFFF11D27:loc_FFF11D27
  FFF11CD9  710104            add     #14h+var_10, sp, r1
  FFF11CDC  754310            mov.l   #10h, r3
  FFF11CDF  754220            mov.l   #20h, r2 ; ' '
  FFF11CE2  7F88              sstr.b
  FFF11CE4  710104            add     #14h+var_10, sp, r1
  FFF11CE7  05FDDC03          bsr.a   sub_FFF4F9E4  ; XREF OUT: 0xFFF4F9E4:sub_FFF4F9E4
  FFF11CEB  0536A101          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF11CEF  EF13              mov.l   r1, r3
  FFF11CF1  710104            add     #14h+var_10, sp, r1
  FFF11CF4  754210            mov.l   #10h, r2
  FFF11CF7  05909600          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF11CFB  711600            add     #0, r1, r6
  FFF11CFE  2029              beq.b   loc_FFF11D27  ; XREF OUT: 0xFFF11D27:loc_FFF11D27
  FFF11D00  710204            add     #14h+var_10, sp, r2
  FFF11D03  FB12AA2C0000      mov.l   #byte_2CAA, r1  ; XREF OUT: 0x00002CAA:byte_2CAA
  FFF11D09  EF63              mov.l   r6, r3
  FFF11D0B  052E6301          bsr.a   sub_FFF28039  ; XREF OUT: 0xFFF28039:sub_FFF28039
  FFF11D0F  6226              add     #2, r6
  FFF11D11  C78688            mov.b   r6, 88h[r8]
  FFF11D14  2E13              bra.b   loc_FFF11D27  ; XREF OUT: 0xFFF11D27:loc_FFF11D27
loc_FFF11D16:
  ; XREF IN: 0xFFF11C99(Code_Near_Jump)
  FFF11D16  F16789            bset    #7, 89h[r6].b
  FFF11D19  FB2222EA0000      mov.l   #byte_EA22, r2  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF11D1F  EF71              mov.l   r7, r1
  FFF11D21  6603              mov.l   #0, r3
  FFF11D23  05E76201          bsr.a   sub_FFF2800A  ; XREF OUT: 0xFFF2800A:sub_FFF2800A
loc_FFF11D27:
  ; XREF IN: 0xFFF11CBF(Code_Near_Jump), 0xFFF11CD3(Code_Near_Jump), 0xFFF11CD7(Code_Near_Jump), 0xFFF11CFE(Code_Near_Jump), 0xFFF11D14(Code_Near_Jump)
  FFF11D27  EF71              mov.l   r7, r1
  FFF11D29  66D2              mov.l   #0Dh, r2
  FFF11D2B  053F9600          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF11D2F  C78173            mov.b   r1, 73h[r8]
  FFF11D32  3F6808            rtsd    #20h, r6-r8
