; ============================================================================
; Function: sub_FFF0F95F
; Address:  0xFFF0F95F - 0xFFF0FA48 (size=233 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F94B (sub_FFF0F940) [Code_Near_Call]
;   <- 0xFFF0FAB9 (sub_FFF0FAA4) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF10E72 (sub_FFF10E72) [Code_Near_Call]
;   -> 0xFFF0E4D1 (sub_FFF0E4D1) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF10D96 (sub_FFF10D96) [Code_Near_Call]
; ============================================================================

sub_FFF0F95F:
  ; XREF IN: 0xFFF0F94B(Code_Near_Call), 0xFFF0FAB9(Code_Near_Jump)
  FFF0F95F  6E69              pushm   r6-r9
  FFF0F961  6040              sub     #4, sp
  FFF0F963  5B12              movu.b  r1, r2
  FFF0F965  FB8214DEF7FF      mov.l   #unk_FFF7DE14, r8  ; XREF OUT: 0xFFF7DE14:unk_FFF7DE14
  FFF0F96B  FDC326            shll    #3, r2, r6
  FFF0F96E  6609              mov.l   #0, r9
  FFF0F970  4B86              add     r8, r6
  FFF0F972  755217            cmp     #17h, r2
  FFF0F975  2805              bge.b   loc_FFF0F97A  ; XREF OUT: 0xFFF0F97A:loc_FFF0F97A
  FFF0F977  389400            bra.w   loc_FFF0FA0B  ; XREF OUT: 0xFFF0FA0B:loc_FFF0FA0B
loc_FFF0F97A:
  ; XREF IN: 0xFFF0F975(Code_Near_Jump)
  FFF0F97A  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0F980  E040              mov.l   [r4], 4+var_4[sp]
  FFF0F982  EC61              mov.l   [r6], r1
  FFF0F984  FB625D8D0000      mov.l   #byte_8D5D, r6  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0F98A  39E814            bsr.w   sub_FFF10E72  ; XREF OUT: 0xFFF10E72:sub_FFF10E72
  FFF0F98D  EF12              mov.l   r1, r2
  FFF0F98F  F467              btst    #7, [r6].b
  FFF0F991  FCDB32            scgeu.l r3
  FFF0F994  EF01              mov.l   sp, r1
  FFF0F996  053BEBFF          bsr.a   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
  FFF0F99A  F467              btst    #7, [r6].b
  FFF0F99C  FCDB22            scgeu.l r2
  FFF0F99F  EF01              mov.l   sp, r1
  FFF0F9A1  6613              mov.l   #1, r3
  FFF0F9A3  05BAEBFF          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF0F9A7  6101              cmp     #0, r1
  FFF0F9A9  2058              beq.b   loc_FFF0FA01  ; XREF OUT: 0xFFF0FA01:loc_FFF0FA01
  FFF0F9AB  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0F9B1  EC47              mov.l   [r4], r7
  FFF0F9B3  FBFE40420F        mov.l   #byte_F4240, r15  ; XREF OUT: 0x000F4240:byte_F4240
  FFF0F9B8  EF75              mov.l   r7, r5
  FFF0F9BA  FC27F5            divu    r15, r5
  FFF0F9BD  4FF5              mul     r15, r5
  FFF0F9BF  4357              sub     r5, r7
  FFF0F9C1  ED882E            mov.l   0B8h[r8], r8
loc_FFF0F9C4:
  ; XREF IN: 0xFFF0F9FF(Code_Near_Jump)
  FFF0F9C4  EC01              mov.l   4+var_4[sp], r1
  FFF0F9C6  FBFE40420F        mov.l   #byte_F4240, r15  ; XREF OUT: 0x000F4240:byte_F4240
  FFF0F9CB  EF15              mov.l   r1, r5
  FFF0F9CD  FC27F5            divu    r15, r5
  FFF0F9D0  4FF5              mul     r15, r5
  FFF0F9D2  FF0451            sub     r5, r1, r4
  FFF0F9D5  4341              sub     r4, r1
  FFF0F9D7  4B71              add     r7, r1
  FFF0F9D9  E301              mov.l   r1, 4+var_4[sp]
  FFF0F9DB  0565EBFF          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF0F9DF  7C71              btst    #7, r1
  FFF0F9E1  2020              beq.b   loc_FFF0FA01  ; XREF OUT: 0xFFF0FA01:loc_FFF0FA01
  FFF0F9E3  F467              btst    #7, [r6].b
  FFF0F9E5  FCDB32            scgeu.l r3
  FFF0F9E8  EF01              mov.l   sp, r1
  FFF0F9EA  EF82              mov.l   r8, r2
  FFF0F9EC  05E5EAFF          bsr.a   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
  FFF0F9F0  F467              btst    #7, [r6].b
  FFF0F9F2  FCDB22            scgeu.l r2
  FFF0F9F5  EF01              mov.l   sp, r1
  FFF0F9F7  6613              mov.l   #1, r3
  FFF0F9F9  0564EBFF          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF0F9FD  6101              cmp     #0, r1
  FFF0F9FF  21C5              bne.b   loc_FFF0F9C4  ; XREF OUT: 0xFFF0F9C4:loc_FFF0F9C4
loc_FFF0FA01:
  ; XREF IN: 0xFFF0F9A9(Code_Near_Jump), 0xFFF0F9E1(Code_Near_Jump)
  FFF0FA01  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0FA07  E004              mov.l   4+var_4[sp], [r4]
  FFF0FA09  2E3A              bra.b   loc_FFF0FA43  ; XREF OUT: 0xFFF0FA43:loc_FFF0FA43
loc_FFF0FA0B:
  ; XREF IN: 0xFFF0F977(Code_Near_Jump)
  FFF0FA0B  FB72C1D50000      mov.l   #byte_D5C1, r7  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0FA11  EF71              mov.l   r7, r1
  FFF0FA13  398313            bsr.w   sub_FFF10D96  ; XREF OUT: 0xFFF10D96:sub_FFF10D96
  FFF0FA16  EC61              mov.l   [r6], r1
  FFF0FA18  395A14            bsr.w   sub_FFF10E72  ; XREF OUT: 0xFFF10E72:sub_FFF10E72
  FFF0FA1B  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FA21  EF12              mov.l   r1, r2
  FFF0FA23  F457              btst    #7, [r5].b
  FFF0FA25  FCDB32            scgeu.l r3
  FFF0FA28  EF71              mov.l   r7, r1
  FFF0FA2A  05A7EAFF          bsr.a   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
  FFF0FA2E  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FA34  F457              btst    #7, [r5].b
  FFF0FA36  FCDB22            scgeu.l r2
  FFF0FA39  EF71              mov.l   r7, r1
  FFF0FA3B  6613              mov.l   #1, r3
  FFF0FA3D  0520EBFF          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF0FA41  EF19              mov.l   r1, r9
loc_FFF0FA43:
  ; XREF IN: 0xFFF0FA09(Code_Near_Jump)
  FFF0FA43  EF91              mov.l   r9, r1
  FFF0FA45  3F6905            rtsd    #14h, r6-r9
