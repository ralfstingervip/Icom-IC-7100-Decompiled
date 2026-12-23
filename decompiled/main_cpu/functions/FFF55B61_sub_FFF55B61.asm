; ============================================================================
; Function: sub_FFF55B61
; Address:  0xFFF55B61 - 0xFFF55BEF (size=142 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55BEF (sub_FFF55BEF) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF55AF7 (sub_FFF55AF7) [Code_Near_Call]
;   -> 0xFFF26150 (sub_FFF26150) [Code_Near_Call]
;   -> 0xFFF559E7 (sub_FFF559E7) [Code_Near_Call]
; ============================================================================

sub_FFF55B61:
  ; XREF IN: 0xFFF55BEF(Code_Near_Jump), 0xFFF8767C(Data_Offset)
  FFF55B61  6E6D              pushm   r6-r13
  FFF55B63  6040              sub     #4, sp
  FFF55B65  3992FF            bsr.w   sub_FFF55AF7  ; XREF OUT: 0xFFF55AF7:sub_FFF55AF7
  FFF55B68  F80604            mov.l   #4, 4+var_4[sp]
  FFF55B6B  FBA27CF20000      mov.l   #byte_F27C, r10  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF55B71  FB72FC080000      mov.l   #byte_8FC, r7  ; XREF OUT: 0x000008FC:byte_8FC
  FFF55B77  FB9204090000      mov.l   #byte_904, r9  ; XREF OUT: 0x00000904:byte_904
  FFF55B7D  FB8220F20000      mov.l   #byte_F220, r8  ; XREF OUT: 0x0000F220:byte_F220
  FFF55B83  FB626CF20000      mov.l   #byte_F26C, r6  ; XREF OUT: 0x0000F26C:byte_F26C
  FFF55B89  FBD260F20000      mov.l   #byte_F260, r13  ; XREF OUT: 0x0000F260:byte_F260
  FFF55B8F  FBC210090000      mov.l   #byte_910, r12  ; XREF OUT: 0x00000910:byte_910
loc_FFF55B95:
  ; XREF IN: 0xFFF55BEA(Code_Near_Jump)
  FFF55B95  58AB              movu.b  [r10], r11
  FFF55B97  EFC1              mov.l   r12, r1
  FFF55B99  754313            mov.l   #13h, r3
  FFF55B9C  754220            mov.l   #20h, r2 ; ' '
  FFF55B9F  7F88              sstr.b
  FFF55BA1  755BFF            cmp     #-1, r11
  FFF55BA4  202C              beq.b   loc_FFF55BD0  ; XREF OUT: 0xFFF55BD0:loc_FFF55BD0
  FFF55BA6  D37B              mov.w   r11, [r7]
  FFF55BA8  EF81              mov.l   r8, r1
  FFF55BAA  754210            mov.l   #10h, r2
  FFF55BAD  05A305FD          bsr.a   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF55BB1  6101              cmp     #0, r1
  FFF55BB3  2110              bne.b   loc_FFF55BC3  ; XREF OUT: 0xFFF55BC3:loc_FFF55BC3
  FFF55BB5  F89402            mov.b   #2, [r9]
  FFF55BB8  EFC1              mov.l   r12, r1
  FFF55BBA  EF82              mov.l   r8, r2
  FFF55BBC  754310            mov.l   #10h, r3
  FFF55BBF  7F8F              smovf
  FFF55BC1  2E13              bra.b   loc_FFF55BD4  ; XREF OUT: 0xFFF55BD4:loc_FFF55BD4
loc_FFF55BC3:
  ; XREF IN: 0xFFF55BB3(Code_Near_Jump)
  FFF55BC3  F89401            mov.b   #1, [r9]
  FFF55BC6  EF63              mov.l   r6, r3
  FFF55BC8  EFD2              mov.l   r13, r2
  FFF55BCA  EFC1              mov.l   r12, r1
  FFF55BCC  391BFE            bsr.w   sub_FFF559E7  ; XREF OUT: 0xFFF559E7:sub_FFF559E7
  FFF55BCF  0D                bra.s   loc_FFF55BD4  ; XREF OUT: 0xFFF55BD4:loc_FFF55BD4
loc_FFF55BD0:
  ; XREF IN: 0xFFF55BA4(Code_Near_Jump)
  FFF55BD0  F879FFFF          mov.w   #-1, [r7]
loc_FFF55BD4:
  ; XREF IN: 0xFFF55BC1(Code_Near_Jump), 0xFFF55BCF(Code_Near_Jump)
  FFF55BD4  EC04              mov.l   4+var_4[sp], r4
  FFF55BD6  71CC13            add     #13h, r12, r12
  FFF55BD9  623D              add     #3, r13
  FFF55BDB  6236              add     #3, r6
  FFF55BDD  6219              add     #1, r9
  FFF55BDF  718810            add     #10h, r8, r8
  FFF55BE2  6227              add     #2, r7
  FFF55BE4  621A              add     #1, r10
  FFF55BE6  6014              sub     #1, r4
  FFF55BE8  E304              mov.l   r4, 4+var_4[sp]
  FFF55BEA  21AB              bne.b   loc_FFF55B95  ; XREF OUT: 0xFFF55B95:loc_FFF55B95
  FFF55BEC  3F6D09            rtsd    #24h, r6-r13
