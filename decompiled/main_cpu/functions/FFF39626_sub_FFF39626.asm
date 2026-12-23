; ============================================================================
; Function: sub_FFF39626
; Address:  0xFFF39626 - 0xFFF396A3 (size=125 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2CC27 (sub_FFF2CBE2) [Code_Near_Call]
;   <- 0xFFF497D5 (sub_FFF4957B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Call]
;   -> 0xFFF394BC (sub_FFF394BC) [Code_Near_Call]
; ============================================================================

sub_FFF39626:
  ; XREF IN: 0xFFF2CC27(Code_Near_Call), 0xFFF497D5(Code_Near_Call)
  FFF39626  7EA6              push.l  r6
  FFF39628  6080              sub     #8, sp
  FFF3962A  A00A              mov.l   r2, 8+var_4[sp]
  FFF3962C  E301              mov.l   r1, 8+var_8[sp]
  FFF3962E  8102              mov.b   r2, 8+var_4[sp]
  FFF39630  7FB8              clrpsw  i
loc_FFF39632:
  ; XREF IN: 0xFFF39637(Code_Near_Jump)
  FFF39632  FD6A05            mvfc    psw, r5
  FFF39635  7D05              btst    #10h, r5
  FFF39637  21FB              bne.b   loc_FFF39632  ; XREF OUT: 0xFFF39632:loc_FFF39632
  FFF39639  EC02              mov.l   8+var_8[sp], r2
  FFF3963B  6673              mov.l   #7, r3
  FFF3963D  FB1207D90000      mov.l   #byte_D907, r1  ; XREF OUT: 0x0000D907:byte_D907
  FFF39643  7F8F              smovf
  FFF39645  7FA8              setpsw  i
  FFF39647  FB420ED90000      mov.l   #byte_D90E, r4  ; XREF OUT: 0x0000D90E:byte_D90E
  FFF3964D  5845              movu.b  [r4], r5
  FFF3964F  6105              cmp     #0, r5
  FFF39651  204F              beq.b   loc_FFF396A0  ; XREF OUT: 0xFFF396A0:loc_FFF396A0
  FFF39653  05F495FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF39657  754126            mov.l   #26h, r1 ; '&'
  FFF3965A  054E98FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3965E  FB6207D90000      mov.l   #byte_D907, r6  ; XREF OUT: 0x0000D907:byte_D907
  FFF39664  5861              movu.b  [r6], r1
  FFF39666  054298FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3966A  B069              movu.b  1[r6], r1
  FFF3966C  053C98FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39670  B0E1              movu.b  2[r6], r1
  FFF39672  053698FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39676  B0E9              movu.b  3[r6], r1
  FFF39678  053098FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3967C  B161              movu.b  4[r6], r1
  FFF3967E  052A98FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39682  B169              movu.b  5[r6], r1
  FFF39684  052498FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39688  B1E1              movu.b  6[r6], r1
  FFF3968A  051E98FC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF3968E  056296FC          bsr.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
  FFF39692  B105              movu.b  8+var_4[sp], r5
  FFF39694  7541CC            mov.l   #-34h, r1
  FFF39697  6105              cmp     #0, r5
  FFF39699  1C                bne.s   loc_FFF3969D  ; XREF OUT: 0xFFF3969D:loc_FFF3969D
  FFF3969A  7541AA            mov.l   #-56h, r1
loc_FFF3969D:
  ; XREF IN: 0xFFF39699(Code_Near_Jump)
  FFF3969D  391FFE            bsr.w   sub_FFF394BC  ; XREF OUT: 0xFFF394BC:sub_FFF394BC
loc_FFF396A0:
  ; XREF IN: 0xFFF39651(Code_Near_Jump)
  FFF396A0  3F6603            rtsd    #0Ch, r6-r6
