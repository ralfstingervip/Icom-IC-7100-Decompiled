; ============================================================================
; Function: sub_FFF7AC43
; Address:  0xFFF7AC43 - 0xFFF7ADB7 (size=372 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7AE3C (sub_FFF7ADB7) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7C385 (sub_FFF7C385) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Jump]
; ============================================================================

sub_FFF7AC43:
  ; XREF IN: 0xFFF7AE3C(Code_Near_Call)
  FFF7AC43  6E6D              pushm   r6-r13
  FFF7AC45  7100E8            add     #-18h, sp, sp
  FFF7AC48  EF24              mov.l   r2, r4
  FFF7AC4A  EF13              mov.l   r1, r3
  FFF7AC4C  6601              mov.l   #0, r1
  FFF7AC4E  FB220000F03F      mov.l   #3FF00000h, r2
  FFF7AC54  05E00B00          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7AC58  FB62A07FF8FF      mov.l   #unk_FFF87FA0, r6  ; XREF OUT: 0xFFF87FA0:unk_FFF87FA0
  FFF7AC5E  E46002            mov.l   [r6], 18h+var_10[sp]
  FFF7AC61  E5600103          mov.l   4[r6], 18h+var_C[sp]
  FFF7AC65  6286              add     #8, r6
  FFF7AC67  A884              mov.l   18h+var_10[sp], r4
  FFF7AC69  A88B              mov.l   18h+var_C[sp], r3
  FFF7AC6B  E302              mov.l   r2, 18h+var_18[sp]
  FFF7AC6D  A009              mov.l   r1, 18h+var_14[sp]
  FFF7AC6F  EC68              mov.l   [r6], r8
  FFF7AC71  A86F              mov.l   4[r6], r7
  FFF7AC73  05E61000          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AC77  EF13              mov.l   r1, r3
  FFF7AC79  EF24              mov.l   r2, r4
  FFF7AC7B  EF82              mov.l   r8, r2
  FFF7AC7D  EF71              mov.l   r7, r1
  FFF7AC7F  05BC0B00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AC83  A082              mov.l   r2, 18h+var_10[sp]
  FFF7AC85  A089              mov.l   r1, 18h+var_C[sp]
  FFF7AC87  6286              add     #8, r6
  FFF7AC89  EC02              mov.l   18h+var_18[sp], r2
  FFF7AC8B  A809              mov.l   18h+var_14[sp], r1
  FFF7AC8D  A884              mov.l   18h+var_10[sp], r4
  FFF7AC8F  A88B              mov.l   18h+var_C[sp], r3
  FFF7AC91  EC68              mov.l   [r6], r8
  FFF7AC93  A86F              mov.l   4[r6], r7
  FFF7AC95  05C41000          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AC99  EF13              mov.l   r1, r3
  FFF7AC9B  EF24              mov.l   r2, r4
  FFF7AC9D  EF82              mov.l   r8, r2
  FFF7AC9F  EF71              mov.l   r7, r1
  FFF7ACA1  059A0B00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7ACA5  A082              mov.l   r2, 18h+var_10[sp]
  FFF7ACA7  A089              mov.l   r1, 18h+var_C[sp]
  FFF7ACA9  6286              add     #8, r6
  FFF7ACAB  EC02              mov.l   18h+var_18[sp], r2
  FFF7ACAD  A809              mov.l   18h+var_14[sp], r1
  FFF7ACAF  A884              mov.l   18h+var_10[sp], r4
  FFF7ACB1  A88B              mov.l   18h+var_C[sp], r3
  FFF7ACB3  EC68              mov.l   [r6], r8
  FFF7ACB5  A86F              mov.l   4[r6], r7
  FFF7ACB7  05A21000          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7ACBB  EF13              mov.l   r1, r3
  FFF7ACBD  EF24              mov.l   r2, r4
  FFF7ACBF  EF82              mov.l   r8, r2
  FFF7ACC1  EF71              mov.l   r7, r1
  FFF7ACC3  05780B00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7ACC7  A082              mov.l   r2, 18h+var_10[sp]
  FFF7ACC9  A089              mov.l   r1, 18h+var_C[sp]
  FFF7ACCB  6286              add     #8, r6
  FFF7ACCD  EC02              mov.l   18h+var_18[sp], r2
  FFF7ACCF  A809              mov.l   18h+var_14[sp], r1
  FFF7ACD1  A884              mov.l   18h+var_10[sp], r4
  FFF7ACD3  A88B              mov.l   18h+var_C[sp], r3
  FFF7ACD5  EC68              mov.l   [r6], r8
  FFF7ACD7  A86F              mov.l   4[r6], r7
  FFF7ACD9  05801000          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7ACDD  EF13              mov.l   r1, r3
  FFF7ACDF  EF24              mov.l   r2, r4
  FFF7ACE1  EF82              mov.l   r8, r2
  FFF7ACE3  EF71              mov.l   r7, r1
  FFF7ACE5  05560B00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7ACE9  A082              mov.l   r2, 18h+var_10[sp]
  FFF7ACEB  A089              mov.l   r1, 18h+var_C[sp]
  FFF7ACED  6286              add     #8, r6
  FFF7ACEF  EC02              mov.l   18h+var_18[sp], r2
  FFF7ACF1  A809              mov.l   18h+var_14[sp], r1
  FFF7ACF3  A884              mov.l   18h+var_10[sp], r4
  FFF7ACF5  A88B              mov.l   18h+var_C[sp], r3
  FFF7ACF7  EC68              mov.l   [r6], r8
  FFF7ACF9  A86F              mov.l   4[r6], r7
  FFF7ACFB  055E1000          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7ACFF  EF13              mov.l   r1, r3
  FFF7AD01  EF24              mov.l   r2, r4
  FFF7AD03  EF82              mov.l   r8, r2
  FFF7AD05  EF71              mov.l   r7, r1
  FFF7AD07  05340B00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AD0B  A082              mov.l   r2, 18h+var_10[sp]
  FFF7AD0D  A089              mov.l   r1, 18h+var_C[sp]
  FFF7AD0F  6286              add     #8, r6
  FFF7AD11  EC02              mov.l   18h+var_18[sp], r2
  FFF7AD13  A809              mov.l   18h+var_14[sp], r1
  FFF7AD15  A884              mov.l   18h+var_10[sp], r4
  FFF7AD17  A88B              mov.l   18h+var_C[sp], r3
  FFF7AD19  EC68              mov.l   [r6], r8
  FFF7AD1B  A86F              mov.l   4[r6], r7
  FFF7AD1D  053C1000          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AD21  EF13              mov.l   r1, r3
  FFF7AD23  EF24              mov.l   r2, r4
  FFF7AD25  EF82              mov.l   r8, r2
  FFF7AD27  EF71              mov.l   r7, r1
  FFF7AD29  05120B00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AD2D  A082              mov.l   r2, 18h+var_10[sp]
  FFF7AD2F  A089              mov.l   r1, 18h+var_C[sp]
  FFF7AD31  716508            add     #8, r6, r5
  FFF7AD34  EC02              mov.l   18h+var_18[sp], r2
  FFF7AD36  A809              mov.l   18h+var_14[sp], r1
  FFF7AD38  A884              mov.l   18h+var_10[sp], r4
  FFF7AD3A  A88B              mov.l   18h+var_C[sp], r3
  FFF7AD3C  EC57              mov.l   [r5], r7
  FFF7AD3E  A85E              mov.l   4[r5], r6
  FFF7AD40  E5500404          mov.l   10h[r5], 18h+var_8[sp]
  FFF7AD44  E5500505          mov.l   14h[r5], 18h+var_4[sp]
  FFF7AD48  EF2D              mov.l   r2, r13
  FFF7AD4A  EF1C              mov.l   r1, r12
  FFF7AD4C  ED5B02            mov.l   8[r5], r11
  FFF7AD4F  ED5A03            mov.l   0Ch[r5], r10
  FFF7AD52  EF29              mov.l   r2, r9
  FFF7AD54  EF18              mov.l   r1, r8
  FFF7AD56  05031000          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AD5A  EF13              mov.l   r1, r3
  FFF7AD5C  EF24              mov.l   r2, r4
  FFF7AD5E  EF72              mov.l   r7, r2
  FFF7AD60  EF61              mov.l   r6, r1
  FFF7AD62  05D90A00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AD66  EF13              mov.l   r1, r3
  FFF7AD68  EF24              mov.l   r2, r4
  FFF7AD6A  EF92              mov.l   r9, r2
  FFF7AD6C  EF81              mov.l   r8, r1
  FFF7AD6E  05EB0F00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AD72  EF13              mov.l   r1, r3
  FFF7AD74  EF24              mov.l   r2, r4
  FFF7AD76  EFB2              mov.l   r11, r2
  FFF7AD78  EFA1              mov.l   r10, r1
  FFF7AD7A  05C10A00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AD7E  EF13              mov.l   r1, r3
  FFF7AD80  EF24              mov.l   r2, r4
  FFF7AD82  EFD2              mov.l   r13, r2
  FFF7AD84  EFC1              mov.l   r12, r1
  FFF7AD86  05D30F00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AD8A  EF13              mov.l   r1, r3
  FFF7AD8C  EF24              mov.l   r2, r4
  FFF7AD8E  A902              mov.l   18h+var_8[sp], r2
  FFF7AD90  A909              mov.l   18h+var_4[sp], r1
  FFF7AD92  05A90A00          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AD96  A082              mov.l   r2, 18h+var_10[sp]
  FFF7AD98  A089              mov.l   r1, 18h+var_C[sp]
  FFF7AD9A  EF27              mov.l   r2, r7
  FFF7AD9C  EF16              mov.l   r1, r6
  FFF7AD9E  EC02              mov.l   18h+var_18[sp], r2
  FFF7ADA0  A809              mov.l   18h+var_14[sp], r1
  FFF7ADA2  05E31500          bsr.a   sub_FFF7C385  ; XREF OUT: 0xFFF7C385:sub_FFF7C385
  FFF7ADA6  EF13              mov.l   r1, r3
  FFF7ADA8  EF24              mov.l   r2, r4
  FFF7ADAA  EF72              mov.l   r7, r2
  FFF7ADAC  EF61              mov.l   r6, r1
  FFF7ADAE  710018            add     #18h, sp, sp
  FFF7ADB1  6F6D              popm    r6-r13
  FFF7ADB3  04A60F00          bra.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
