; ============================================================================
; Function: sub_FFF1118A
; Address:  0xFFF1118A - 0xFFF111CA (size=64 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF1118A:
  ; XREF IN: 0xFFF23AD2(Data_Offset)
  FFF1118A  FBF210040000      mov.l   #byte_410, r15  ; XREF OUT: 0x00000410:byte_410
  FFF11190  59F110            movu.b  10h[r15], r1
  FFF11193  755159            cmp     #59h, r1 ; 'Y'
  FFF11196  11                beq.s   loc_FFF1119F  ; XREF OUT: 0xFFF1119F:loc_FFF1119F
  FFF11197  755158            cmp     #58h, r1 ; 'X'
  FFF1119A  15                beq.s   loc_FFF1119F  ; XREF OUT: 0xFFF1119F:loc_FFF1119F
  FFF1119B  755156            cmp     #56h, r1 ; 'V'
  FFF1119E  1E                bne.s   loc_FFF111A4  ; XREF OUT: 0xFFF111A4:loc_FFF111A4
loc_FFF1119F:
  ; XREF IN: 0xFFF11196(Code_Near_Jump), 0xFFF1119A(Code_Near_Jump)
  FFF1119F  6603              mov.l   #0, r3
  FFF111A1  EF32              mov.l   r3, r2
  FFF111A3  09                bra.s   loc_FFF111AC  ; XREF OUT: 0xFFF111AC:loc_FFF111AC
loc_FFF111A4:
  ; XREF IN: 0xFFF1119E(Code_Near_Jump)
  FFF111A4  755115            cmp     #15h, r1
  FFF111A7  1A                bne.s   loc_FFF111B1  ; XREF OUT: 0xFFF111B1:loc_FFF111B1
  FFF111A8  6603              mov.l   #0, r3
  FFF111AA  6612              mov.l   #1, r2
loc_FFF111AC:
  ; XREF IN: 0xFFF111A3(Code_Near_Jump)
  FFF111AC  3902FE            bsr.w   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF111AF  2E10              bra.b   loc_FFF111BF  ; XREF OUT: 0xFFF111BF:loc_FFF111BF
loc_FFF111B1:
  ; XREF IN: 0xFFF111A7(Code_Near_Jump)
  FFF111B1  6101              cmp     #0, r1
  FFF111B3  200C              beq.b   loc_FFF111BF  ; XREF OUT: 0xFFF111BF:loc_FFF111BF
  FFF111B5  6603              mov.l   #0, r3
  FFF111B7  EDF205            mov.l   14h[r15], r2
  FFF111BA  EF34              mov.l   r3, r4
  FFF111BC  39B1FD            bsr.w   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF111BF:
  ; XREF IN: 0xFFF111AF(Code_Near_Jump), 0xFFF111B3(Code_Near_Jump)
  FFF111BF  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF111C5  F054              bset    #4, [r5].b
  FFF111C7  6601              mov.l   #0, r1
  FFF111C9  02                rts
