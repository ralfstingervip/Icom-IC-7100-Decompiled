; ============================================================================
; Function: sub_FFF51B28
; Address:  0xFFF51B28 - 0xFFF51BA8 (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51CD7 (sub_FFF51CB3) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF4D0DD (sub_FFF4D0DD) [Code_Near_Call]
;   -> 0xFFF4D115 (sub_FFF4D115) [Code_Near_Call]
;   -> 0xFFF4D0F5 (sub_FFF4D0F5) [Code_Near_Call]
;   -> 0xFFF4D1EF (sub_FFF4D1EF) [Code_Near_Call]
;   -> 0xFFF4D23C (sub_FFF4D23C) [Code_Near_Call]
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
; ============================================================================

sub_FFF51B28:
  ; XREF IN: 0xFFF51CD7(Code_Near_Call)
  FFF51B28  6E68              pushm   r6-r8
  FFF51B2A  6040              sub     #4, sp
  FFF51B2C  FB82C40C0000      mov.l   #byte_CC4, r8  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51B32  5985EC            movu.b  0ECh[r8], r5
  FFF51B35  EF17              mov.l   r1, r7
  FFF51B37  6115              cmp     #1, r5
  FFF51B39  200C              beq.b   loc_FFF51B45  ; XREF OUT: 0xFFF51B45:loc_FFF51B45
  FFF51B3B  6125              cmp     #2, r5
  FFF51B3D  2021              beq.b   loc_FFF51B5E  ; XREF OUT: 0xFFF51B5E:loc_FFF51B5E
  FFF51B3F  6135              cmp     #3, r5
  FFF51B41  2031              beq.b   loc_FFF51B72  ; XREF OUT: 0xFFF51B72:loc_FFF51B72
  FFF51B43  2E5E              bra.b   loc_FFF51BA1  ; XREF OUT: 0xFFF51BA1:loc_FFF51BA1
loc_FFF51B45:
  ; XREF IN: 0xFFF51B39(Code_Near_Jump)
  FFF51B45  5886              movu.b  [r8], r6
  FFF51B47  0596B5FF          bsr.a   sub_FFF4D0DD  ; XREF OUT: 0xFFF4D0DD:sub_FFF4D0DD
  FFF51B4B  4716              cmp     r1, r6
  FFF51B4D  1F                bne.s   loc_FFF51B54  ; XREF OUT: 0xFFF51B54:loc_FFF51B54
  FFF51B4E  05C7B5FF          bsr.a   sub_FFF4D115  ; XREF OUT: 0xFFF4D115:sub_FFF4D115
  FFF51B52  2E4A              bra.b   loc_FFF51B9C  ; XREF OUT: 0xFFF51B9C:loc_FFF51B9C
loc_FFF51B54:
  ; XREF IN: 0xFFF51B4D(Code_Near_Jump)
  FFF51B54  5881              movu.b  [r8], r1
  FFF51B56  6602              mov.l   #0, r2
  FFF51B58  059DB5FF          bsr.a   sub_FFF4D0F5  ; XREF OUT: 0xFFF4D0F5:sub_FFF4D0F5
  FFF51B5C  2E40              bra.b   loc_FFF51B9C  ; XREF OUT: 0xFFF51B9C:loc_FFF51B9C
loc_FFF51B5E:
  ; XREF IN: 0xFFF51B3D(Code_Near_Jump)
  FFF51B5E  5886              movu.b  [r8], r6
  FFF51B60  6601              mov.l   #0, r1
  FFF51B62  058DB6FF          bsr.a   sub_FFF4D1EF  ; XREF OUT: 0xFFF4D1EF:sub_FFF4D1EF
  FFF51B66  4716              cmp     r1, r6
  FFF51B68  212E              bne.b   loc_FFF51B96  ; XREF OUT: 0xFFF51B96:loc_FFF51B96
  FFF51B6A  6611              mov.l   #1, r1
  FFF51B6C  05D0B6FF          bsr.a   sub_FFF4D23C  ; XREF OUT: 0xFFF4D23C:sub_FFF4D23C
  FFF51B70  2E2C              bra.b   loc_FFF51B9C  ; XREF OUT: 0xFFF51B9C:loc_FFF51B9C
loc_FFF51B72:
  ; XREF IN: 0xFFF51B41(Code_Near_Jump)
  FFF51B72  0569DEFF          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF51B76  E301              mov.l   r1, 4+var_4[sp]
  FFF51B78  5805              movu.b  4+var_4[sp], r5
  FFF51B7A  6125              cmp     #2, r5
  FFF51B7C  211A              bne.b   loc_FFF51B96  ; XREF OUT: 0xFFF51B96:loc_FFF51B96
  FFF51B7E  B80E              movu.w  4+var_2[sp], r6
  FFF51B80  EF61              mov.l   r6, r1
  FFF51B82  05E37100          bsr.a   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF51B86  6101              cmp     #0, r1
  FFF51B88  200E              beq.b   loc_FFF51B96  ; XREF OUT: 0xFFF51B96:loc_FFF51B96
  FFF51B8A  EF61              mov.l   r6, r1
  FFF51B8C  05C77300          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF51B90  4481              cmp     [r8], r1
  FFF51B92  1C                bne.s   loc_FFF51B96  ; XREF OUT: 0xFFF51B96:loc_FFF51B96
  FFF51B93  EF65              mov.l   r6, r5
  FFF51B95  09                bra.s   loc_FFF51B9E  ; XREF OUT: 0xFFF51B9E:loc_FFF51B9E
loc_FFF51B96:
  ; XREF IN: 0xFFF51B68(Code_Near_Jump), 0xFFF51B7C(Code_Near_Jump), 0xFFF51B88(Code_Near_Jump), 0xFFF51B92(Code_Near_Jump)
  FFF51B96  5881              movu.b  [r8], r1
  FFF51B98  0594B6FF          bsr.a   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
loc_FFF51B9C:
  ; XREF IN: 0xFFF51B52(Code_Near_Jump), 0xFFF51B5C(Code_Near_Jump), 0xFFF51B70(Code_Near_Jump)
  FFF51B9C  EF15              mov.l   r1, r5
loc_FFF51B9E:
  ; XREF IN: 0xFFF51B95(Code_Near_Jump)
  FFF51B9E  4375              sub     r7, r5
  FFF51BA0  0B                bra.s   loc_FFF51BA3  ; XREF OUT: 0xFFF51BA3:loc_FFF51BA3
loc_FFF51BA1:
  ; XREF IN: 0xFFF51B43(Code_Near_Jump)
  FFF51BA1  6605              mov.l   #0, r5
loc_FFF51BA3:
  ; XREF IN: 0xFFF51BA0(Code_Near_Jump)
  FFF51BA3  5F51              movu.w  r5, r1
  FFF51BA5  3F6804            rtsd    #10h, r6-r8
