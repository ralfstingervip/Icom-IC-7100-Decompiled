; ============================================================================
; Function: sub_FFF2649D
; Address:  0xFFF2649D - 0xFFF26510 (size=115 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2652B (sub_FFF26510) [Code_Near_Jump]
;   <- 0xFFF300A8 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30369 (sub_FFF30325) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3942F (sub_FFF3942F) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF396A3 (sub_FFF396A3) [Code_Near_Call]
; ============================================================================

sub_FFF2649D:
  ; XREF IN: 0xFFF2652B(Code_Near_Jump), 0xFFF300A8(Code_Near_Call), 0xFFF30369(Code_Near_Call)
  FFF2649D  6E67              pushm   r6-r7
  FFF2649F  6080              sub     #8, sp
  FFF264A1  EF17              mov.l   r1, r7
  FFF264A3  EF26              mov.l   r2, r6
  FFF264A5  058A2F01          bsr.a   sub_FFF3942F  ; XREF OUT: 0xFFF3942F:sub_FFF3942F
  FFF264A9  6101              cmp     #0, r1
  FFF264AB  2056              beq.b   loc_FFF26501  ; XREF OUT: 0xFFF26501:loc_FFF26501
  FFF264AD  EF01              mov.l   sp, r1
  FFF264AF  5B66              movu.b  r6, r6
  FFF264B1  05293101          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF264B5  6106              cmp     #0, r6
  FFF264B7  202A              beq.b   loc_FFF264E1  ; XREF OUT: 0xFFF264E1:loc_FFF264E1
  FFF264B9  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF264BF  DC55              mov.w   [r5], r5
  FFF264C1  3C0200            mov.b   #0, 8+var_6[sp]
  FFF264C4  F8090102          mov.w   #201h, 8+var_8[sp]
  FFF264C8  7515FB            mul     #-5, r5
  FFF264CB  6040              sub     #4, sp
  FFF264CD  D305              mov.w   r5, 0Ch+var_C[sp]
  FFF264CF  710408            add     #0Ch+var_4, sp, r4
  FFF264D2  710304            add     #0Ch+var_8, sp, r3
  FFF264D5  710208            add     #0Ch+var_4, sp, r2
  FFF264D8  710104            add     #0Ch+var_8, sp, r1
  FFF264DB  05216703          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF264DF  6240              add     #4, sp
loc_FFF264E1:
  ; XREF IN: 0xFFF264B7(Code_Near_Jump)
  FFF264E1  6040              sub     #4, sp
  FFF264E3  3C0206            mov.b   #6, 0Ch+var_A[sp]
  FFF264E6  F8090002          mov.w   #200h, 0Ch+var_C[sp]
  FFF264EA  EF72              mov.l   r7, r2
  FFF264EC  710108            add     #0Ch+var_4, sp, r1
  FFF264EF  6624              mov.l   #2, r4
  FFF264F1  6613              mov.l   #1, r3
  FFF264F3  3951EB            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF264F6  6240              add     #4, sp
  FFF264F8  05AB3101          bsr.a   sub_FFF396A3  ; XREF OUT: 0xFFF396A3:sub_FFF396A3
  FFF264FC  8171              mov.b   r1, 4[r7]
  FFF264FE  3F6704            rtsd    #10h, r6-r7
loc_FFF26501:
  ; XREF IN: 0xFFF264AB(Code_Near_Jump)
  FFF26501  EF71              mov.l   r7, r1
  FFF26503  6643              mov.l   #4, r3
  FFF26505  754220            mov.l   #20h, r2 ; ' '
  FFF26508  7F88              sstr.b
  FFF2650A  3C7400            mov.b   #0, 4[r7]
  FFF2650D  3F6704            rtsd    #10h, r6-r7
