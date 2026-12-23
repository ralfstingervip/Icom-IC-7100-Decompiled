; ============================================================================
; Function: sub_FFF075FF
; Address:  0xFFF075FF - 0xFFF07671 (size=114 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF076FE (sub_FFF076D6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AABF (sub_FFF1AABF) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
; ============================================================================

sub_FFF075FF:
  ; XREF IN: 0xFFF076FE(Code_Near_Call)
  FFF075FF  6E68              pushm   r6-r8
  FFF07601  6040              sub     #4, sp
  FFF07603  EF17              mov.l   r1, r7
  FFF07605  FD3876            movu.b  [r7+], r6
  FFF07608  F80401            mov.b   #1, 4+var_4[sp]
  FFF0760B  EF61              mov.l   r6, r1
  FFF0760D  EFF8              mov.l   r15, r8
  FFF0760F  05B03401          bsr.a   sub_FFF1AABF  ; XREF OUT: 0xFFF1AABF:sub_FFF1AABF
  FFF07613  6101              cmp     #0, r1
  FFF07615  2057              beq.b   loc_FFF0766C  ; XREF OUT: 0xFFF0766C:loc_FFF0766C
  FFF07617  EF61              mov.l   r6, r1
  FFF07619  053F3301          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF0761D  755111            cmp     #11h, r1
  FFF07620  244C              bgtu.b  loc_FFF0766C  ; XREF OUT: 0xFFF0766C:loc_FFF0766C
  FFF07622  FB525181F9FF      mov.l   #unk_FFF98151, r5  ; XREF OUT: 0xFFF98151:unk_FFF98151
  FFF07628  FB32DFE90000      mov.l   #byte_E9DF, r3  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0762E  FEC156            movu.b  [r1, r5], r6
  FFF07631  5835              movu.b  [r3], r5
  FFF07633  6105              cmp     #0, r5
  FFF07635  1D                bne.s   loc_FFF0763A  ; XREF OUT: 0xFFF0763A:loc_FFF0763A
  FFF07636  6186              cmp     #8, r6
  FFF07638  2034              beq.b   loc_FFF0766C  ; XREF OUT: 0xFFF0766C:loc_FFF0766C
loc_FFF0763A:
  ; XREF IN: 0xFFF07635(Code_Near_Jump)
  FFF0763A  7556FF            cmp     #-1, r6
  FFF0763D  202F              beq.b   loc_FFF0766C  ; XREF OUT: 0xFFF0766C:loc_FFF0766C
  FFF0763F  5873              movu.b  [r7], r3
  FFF07641  6196              cmp     #9, r6
  FFF07643  200C              beq.b   loc_FFF0764F  ; XREF OUT: 0xFFF0764F:loc_FFF0764F
  FFF07645  6113              cmp     #1, r3
  FFF07647  2925              blt.b   loc_FFF0766C  ; XREF OUT: 0xFFF0766C:loc_FFF0766C
  FFF07649  6133              cmp     #3, r3
  FFF0764B  2B08              ble.b   loc_FFF07653  ; XREF OUT: 0xFFF07653:loc_FFF07653
  FFF0764D  2E1F              bra.b   loc_FFF0766C  ; XREF OUT: 0xFFF0766C:loc_FFF0766C
loc_FFF0764F:
  ; XREF IN: 0xFFF07643(Code_Near_Jump)
  FFF0764F  6113              cmp     #1, r3
  FFF07651  211B              bne.b   loc_FFF0766C  ; XREF OUT: 0xFFF0766C:loc_FFF0766C
loc_FFF07653:
  ; XREF IN: 0xFFF0764B(Code_Near_Jump)
  FFF07653  B00C              movu.b  4+var_3[sp], r4
  FFF07655  64F6              and     #0Fh, r6
  FFF07657  7624F000          and     #0F0h, r4
  FFF0765B  6013              sub     #1, r3
  FFF0765D  5764              or      r6, r4
  FFF0765F  64F3              and     #0Fh, r3
  FFF07661  64F4              and     #0Fh, r4
  FFF07663  6C43              shll    #4, r3
  FFF07665  5734              or      r3, r4
  FFF07667  800C              mov.b   r4, 4+var_3[sp]
  FFF07669  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF0766C:
  ; XREF IN: 0xFFF07615(Code_Near_Jump), 0xFFF07620(Code_Near_Jump), 0xFFF07638(Code_Near_Jump), 0xFFF0763D(Code_Near_Jump), 0xFFF07647(Code_Near_Jump), 0xFFF0764D(Code_Near_Jump), 0xFFF07651(Code_Near_Jump)
  FFF0766C  D008              mov.w   4+var_4[sp], [r8]
  FFF0766E  3F6804            rtsd    #10h, r6-r8
