; ============================================================================
; Function: sub_FFF6F2CF
; Address:  0xFFF6F2CF - 0xFFF6F2F3 (size=105 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF6EE49 (sub_FFF6ED05) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6F2F3 (sub_FFF6F2F3) [Code_Near_Call]
;   -> 0xFFF6F30A (sub_FFF6F30A) [Code_Near_Call]
;   -> 0xFFF6F322 (sub_FFF6F322) [Code_Near_Call]
;   -> 0xFFF6F33D (sub_FFF6F33D) [Code_Near_Call]
;   -> 0xFFF6F374 (sub_FFF6F374) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF6F2CF..0xFFF6F2F3 ---
sub_FFF6F2CF:
  ; XREF IN: 0xFFF6EE49(Code_Near_Call)
  FFF6F2CF  FB4286270100      mov.l   #byte_12786, r4  ; XREF OUT: 0x00012786:byte_12786
  FFF6F2D5  F84401            mov.b   #1, [r4]
  FFF6F2D8  FB42A0270000      mov.l   #byte_27A0, r4  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F2DE  F84400            mov.b   #0, [r4]
  FFF6F2E1  391200            bsr.w   sub_FFF6F2F3  ; XREF OUT: 0xFFF6F2F3:sub_FFF6F2F3
  FFF6F2E4  392600            bsr.w   sub_FFF6F30A  ; XREF OUT: 0xFFF6F30A:sub_FFF6F30A
  FFF6F2E7  393B00            bsr.w   sub_FFF6F322  ; XREF OUT: 0xFFF6F322:sub_FFF6F322
  FFF6F2EA  395300            bsr.w   sub_FFF6F33D  ; XREF OUT: 0xFFF6F33D:sub_FFF6F33D
  FFF6F2ED  398700            bsr.w   sub_FFF6F374  ; XREF OUT: 0xFFF6F374:sub_FFF6F374
  FFF6F2F0  38FA00            bra.w   loc_FFF6F3EA  ; XREF OUT: 0xFFF6F3EA:loc_FFF6F3EA
; --- Chunk 0xFFF6F3EA..0xFFF6F42F ---
loc_FFF6F3EA:
  ; XREF IN: 0xFFF6F2F0(Code_Near_Jump)
  FFF6F3EA  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF6F3F0  B145              movu.b  4[r4], r5
  FFF6F3F2  64F5              and     #0Fh, r5
  FFF6F3F4  6185              cmp     #8, r5
  FFF6F3F6  2138              bne.b   loc_FFF6F42E  ; XREF OUT: 0xFFF6F42E:loc_FFF6F42E
  FFF6F3F8  FB52E4E90000      mov.l   #byte_E9E4, r5  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF6F3FE  FB12BC270000      mov.l   #byte_27BC, r1  ; XREF OUT: 0x000027BC:byte_27BC
  FFF6F404  F456              btst    #6, [r5].b
  FFF6F406  200E              beq.b   loc_FFF6F414  ; XREF OUT: 0xFFF6F414:loc_FFF6F414
  FFF6F408  FB2200EA0000      mov.l   #byte_EA00, r2  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF6F40E  6683              mov.l   #8, r3
  FFF6F410  7F8F              smovf
  FFF6F412  2E0C              bra.b   loc_FFF6F41E  ; XREF OUT: 0xFFF6F41E:loc_FFF6F41E
loc_FFF6F414:
  ; XREF IN: 0xFFF6F406(Code_Near_Jump)
  FFF6F414  FB2208EA0000      mov.l   #byte_EA08, r2  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF6F41A  6683              mov.l   #8, r3
  FFF6F41C  7F8F              smovf
loc_FFF6F41E:
  ; XREF IN: 0xFFF6F412(Code_Near_Jump)
  FFF6F41E  FB12CC270000      mov.l   #byte_27CC, r1  ; XREF OUT: 0x000027CC:byte_27CC
  FFF6F424  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF6F42A  6683              mov.l   #8, r3
  FFF6F42C  7F8F              smovf
loc_FFF6F42E:
  ; XREF IN: 0xFFF6F3F6(Code_Near_Jump)
  FFF6F42E  02                rts
