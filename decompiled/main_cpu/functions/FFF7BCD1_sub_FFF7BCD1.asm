; ============================================================================
; Function: sub_FFF7BCD1
; Address:  0xFFF7BCD1 - 0xFFF7BD59 (size=136 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF177AA (sub_FFF1769D) [Code_Near_Call]
;   <- 0xFFF406AB (sub_FFF4068F) [Code_Near_Call]
;   <- 0xFFF5B35D (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B390 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B3E9 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5CA1C (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5CA9A (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF7B3DE (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B3F5 (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B53E (sub_FFF7B4D3) [Code_Near_Call]
;   <- 0xFFF7B555 (sub_FFF7B4D3) [Code_Near_Call]
; ============================================================================

sub_FFF7BCD1:
  ; XREF IN: 0xFFF177AA(Code_Near_Call), 0xFFF406AB(Code_Near_Call), 0xFFF5B35D(Code_Near_Call), 0xFFF5B390(Code_Near_Call), 0xFFF5B3E9(Code_Near_Call), 0xFFF5CA1C(Code_Near_Call), 0xFFF5CA9A(Code_Near_Call)
  FFF7BCD1  6605              mov.l   #0, r5
  FFF7BCD3  0C                bra.s   loc_FFF7BCD7  ; XREF OUT: 0xFFF7BCD7:loc_FFF7BCD7
loc_FFF7BCD4:
  ; XREF IN: 0xFFF7B3DE(Code_Near_Call), 0xFFF7B3F5(Code_Near_Call), 0xFFF7B53E(Code_Near_Call), 0xFFF7B555(Code_Near_Call)
  FFF7BCD4  FB56FF            mov.l   #-1, r5
loc_FFF7BCD7:
  ; XREF IN: 0xFFF7BCD3(Code_Near_Jump)
  FFF7BCD7  EF24              mov.l   r2, r4
  FFF7BCD9  EF23              mov.l   r2, r3
  FFF7BCDB  6943              shlr    #14h, r3
  FFF7BCDD  7623FF07          and     #7FFh, r3
  FFF7BCE1  7722FFFF0F        and     #0FFFFFh, r2
  FFF7BCE6  723301FC          add     #-3FFh, r3, r3
  FFF7BCEA  6103              cmp     #0, r3
  FFF7BCEC  2946              blt.b   loc_FFF7BD32  ; XREF OUT: 0xFFF7BD32:loc_FFF7BD32
  FFF7BCEE  71551F            add     #1Fh, r5, r5
  FFF7BCF1  4753              cmp     r5, r3
  FFF7BCF3  2A42              bgt.b   loc_FFF7BD35  ; XREF OUT: 0xFFF7BD35:loc_FFF7BD35
  FFF7BCF5  EF45              mov.l   r4, r5
  FFF7BCF7  77250000F0        and     #-100000h, r5
  FFF7BCFC  74050000E0C1      cmp     #-3E200000h, r5
  FFF7BD02  2049              beq.b   loc_FFF7BD4B  ; XREF OUT: 0xFFF7BD4B:loc_FFF7BD4B
  FFF7BD04  7732000010        or      #100000h, r2
  FFF7BD09  7133EC            add     #-14h, r3, r3
  FFF7BD0C  201D              beq.b   loc_FFF7BD29  ; XREF OUT: 0xFFF7BD29:loc_FFF7BD29
  FFF7BD0E  2716              bn.b    loc_FFF7BD24  ; XREF OUT: 0xFFF7BD24:loc_FFF7BD24
  FFF7BD10  FD6232            shll    r3, r2
  FFF7BD13  7E13              neg     r3
  FFF7BD15  713320            add     #20h, r3, r3 ; ' '
  FFF7BD18  FD6031            shlr    r3, r1
  FFF7BD1B  5721              or      r2, r1
  FFF7BD1D  6C14              shll    #1, r4
  FFF7BD1F  2312              bltu.b  loc_FFF7BD31  ; XREF OUT: 0xFFF7BD31:loc_FFF7BD31
  FFF7BD21  7E11              neg     r1
  FFF7BD23  02                rts
loc_FFF7BD24:
  ; XREF IN: 0xFFF7BD0E(Code_Near_Jump)
  FFF7BD24  7E13              neg     r3
  FFF7BD26  FD6032            shlr    r3, r2
loc_FFF7BD29:
  ; XREF IN: 0xFFF7BD0C(Code_Near_Jump)
  FFF7BD29  EF21              mov.l   r2, r1
  FFF7BD2B  6C14              shll    #1, r4
  FFF7BD2D  2304              bltu.b  loc_FFF7BD31  ; XREF OUT: 0xFFF7BD31:loc_FFF7BD31
  FFF7BD2F  7E11              neg     r1
loc_FFF7BD31:
  ; XREF IN: 0xFFF7BD1F(Code_Near_Jump), 0xFFF7BD2D(Code_Near_Jump), 0xFFF7BD42(Code_Near_Jump), 0xFFF7BD50(Code_Near_Jump)
  FFF7BD31  02                rts
loc_FFF7BD32:
  ; XREF IN: 0xFFF7BCEC(Code_Near_Jump)
  FFF7BD32  6601              mov.l   #0, r1
  FFF7BD34  02                rts
loc_FFF7BD35:
  ; XREF IN: 0xFFF7BCF3(Code_Near_Jump)
  FFF7BD35  75551F            cmp     #1Fh, r5
  FFF7BD38  2013              beq.b   loc_FFF7BD4B  ; XREF OUT: 0xFFF7BD4B:loc_FFF7BD4B
  FFF7BD3A  FB12FFFFFF7F      mov.l   #7FFFFFFFh, r1
  FFF7BD40  6C14              shll    #1, r4
  FFF7BD42  23EF              bltu.b  loc_FFF7BD31  ; XREF OUT: 0xFFF7BD31:loc_FFF7BD31
  FFF7BD44  FB1200000080      mov.l   #80000000h, r1
  FFF7BD4A  02                rts
loc_FFF7BD4B:
  ; XREF IN: 0xFFF7BD02(Code_Near_Jump), 0xFFF7BD38(Code_Near_Jump)
  FFF7BD4B  FB16FF            mov.l   #-1, r1
  FFF7BD4E  6C14              shll    #1, r4
  FFF7BD50  23E1              bltu.b  loc_FFF7BD31  ; XREF OUT: 0xFFF7BD31:loc_FFF7BD31
  FFF7BD52  FB1200000080      mov.l   #80000000h, r1
  FFF7BD58  02                rts
