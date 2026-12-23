; ============================================================================
; Function: sub_FFF778DB
; Address:  0xFFF778DB - 0xFFF77924 (size=73 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF74EE6 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF753F6 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF779BC (sub_FFF77924) [Code_Near_Call]
;   <- 0xFFF779F9 (sub_FFF77924) [Code_Near_Call]
;   <- 0xFFF77AAC (sub_FFF77A28) [Code_Near_Call]
;   <- 0xFFF77B06 (sub_FFF77A28) [Code_Near_Call]
;   <- 0xFFF77BC7 (sub_FFF77B49) [Code_Near_Call]
;   <- 0xFFF77C09 (sub_FFF77B49) [Code_Near_Call]
;   <- 0xFFF78223 (sub_FFF781EA) [Code_Near_Call]
;   <- 0xFFF78BEC (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF7922E (sub_FFF79182) [Code_Near_Call]
; ============================================================================

sub_FFF778DB:
  ; XREF IN: 0xFFF74EE6(Code_Near_Call), 0xFFF753F6(Code_Near_Call), 0xFFF779BC(Code_Near_Call), 0xFFF779F9(Code_Near_Call), 0xFFF77AAC(Code_Near_Call), 0xFFF77B06(Code_Near_Call), 0xFFF77BC7(Code_Near_Call), 0xFFF77C09(Code_Near_Call), ... (+3)
  FFF778DB  6E69              pushm   r6-r9
  FFF778DD  B895              movu.w  4[r1], r5
  FFF778DF  EF47              mov.l   r4, r7
  FFF778E1  EF38              mov.l   r3, r8
  FFF778E3  EF29              mov.l   r2, r9
  FFF778E5  EF16              mov.l   r1, r6
  FFF778E7  7CA5              btst    #0Ah, r5
  FFF778E9  1D                bne.s   loc_FFF778EE  ; XREF OUT: 0xFFF778EE:loc_FFF778EE
  FFF778EA  7C47              btst    #4, r7
  FFF778EC  2033              beq.b   loc_FFF7791F  ; XREF OUT: 0xFFF7791F:loc_FFF7791F
loc_FFF778EE:
  ; XREF IN: 0xFFF778E9(Code_Near_Jump)
  FFF778EE  FBF2F02B0000      mov.l   #byte_2BF0, r15  ; XREF OUT: 0x00002BF0:byte_2BF0
  FFF778F4  ECF5              mov.l   [r15], r5
  FFF778F6  FB4AFFB9          mov.l   #-4601h, r4
  FFF778FA  6105              cmp     #0, r5
  FFF778FC  201E              beq.b   loc_FFF7791A  ; XREF OUT: 0xFFF7791A:loc_FFF7791A
loc_FFF778FE:
  ; XREF IN: 0xFFF77918(Code_Near_Jump)
  FFF778FE  FBF2F02B0000      mov.l   #byte_2BF0, r15  ; XREF OUT: 0x00002BF0:byte_2BF0
  FFF77904  EC61              mov.l   [r6], r1
  FFF77906  ECF5              mov.l   [r15], r5
  FFF77908  EF92              mov.l   r9, r2
  FFF7790A  EF83              mov.l   r8, r3
  FFF7790C  EF74              mov.l   r7, r4
  FFF7790E  7F15              jsr     r5
  FFF77910  711400            add     #0, r1, r4
  FFF77913  1F                bne.s   loc_FFF7791A  ; XREF OUT: 0xFFF7791A:loc_FFF7791A
  FFF77914  B8E5              movu.w  4[r6], r5
  FFF77916  7CA5              btst    #0Ah, r5
  FFF77918  21E6              bne.b   loc_FFF778FE  ; XREF OUT: 0xFFF778FE:loc_FFF778FE
loc_FFF7791A:
  ; XREF IN: 0xFFF778FC(Code_Near_Jump), 0xFFF77913(Code_Near_Jump)
  FFF7791A  EF41              mov.l   r4, r1
  FFF7791C  3F6904            rtsd    #10h, r6-r9
loc_FFF7791F:
  ; XREF IN: 0xFFF778EC(Code_Near_Jump)
  FFF7791F  6601              mov.l   #0, r1
  FFF77921  3F6904            rtsd    #10h, r6-r9
