; ============================================================================
; Function: sub_FFF6F2B1
; Address:  0xFFF6F2B1 - 0xFFF6F2CF (size=91 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF6ED81 (sub_FFF6ED05) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF6F2F3 (sub_FFF6F2F3) [Code_Near_Call]
;   -> 0xFFF6F30A (sub_FFF6F30A) [Code_Near_Call]
;   -> 0xFFF6F322 (sub_FFF6F322) [Code_Near_Call]
;   -> 0xFFF6F33D (sub_FFF6F33D) [Code_Near_Call]
;   -> 0xFFF6F34E (sub_FFF6F34E) [Code_Near_Call]
;   -> 0xFFF6F374 (sub_FFF6F374) [Code_Near_Call]
;   -> 0xFFF57AA5 (sub_FFF57AA5) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF6F2B1..0xFFF6F2CF ---
sub_FFF6F2B1:
  ; XREF IN: 0xFFF6ED81(Code_Near_Call)
  FFF6F2B1  FB42A0270000      mov.l   #byte_27A0, r4  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F2B7  F84401            mov.b   #1, [r4]
  FFF6F2BA  393900            bsr.w   sub_FFF6F2F3  ; XREF OUT: 0xFFF6F2F3:sub_FFF6F2F3
  FFF6F2BD  394D00            bsr.w   sub_FFF6F30A  ; XREF OUT: 0xFFF6F30A:sub_FFF6F30A
  FFF6F2C0  396200            bsr.w   sub_FFF6F322  ; XREF OUT: 0xFFF6F322:sub_FFF6F322
  FFF6F2C3  397A00            bsr.w   sub_FFF6F33D  ; XREF OUT: 0xFFF6F33D:sub_FFF6F33D
  FFF6F2C6  398800            bsr.w   sub_FFF6F34E  ; XREF OUT: 0xFFF6F34E:sub_FFF6F34E
  FFF6F2C9  39AB00            bsr.w   sub_FFF6F374  ; XREF OUT: 0xFFF6F374:sub_FFF6F374
  FFF6F2CC  38E100            bra.w   loc_FFF6F3AD  ; XREF OUT: 0xFFF6F3AD:loc_FFF6F3AD
; --- Chunk 0xFFF6F3AD..0xFFF6F3EA ---
loc_FFF6F3AD:
  ; XREF IN: 0xFFF6F2CC(Code_Near_Jump)
  FFF6F3AD  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF6F3B3  B145              movu.b  4[r4], r5
  FFF6F3B5  64F5              and     #0Fh, r5
  FFF6F3B7  6185              cmp     #8, r5
  FFF6F3B9  2130              bne.b   loc_FFF6F3E9  ; XREF OUT: 0xFFF6F3E9:loc_FFF6F3E9
  FFF6F3BB  FB1294160100      mov.l   #byte_11694, r1  ; XREF OUT: 0x00011694:byte_11694
  FFF6F3C1  05E486FE          bsr.a   sub_FFF57AA5  ; XREF OUT: 0xFFF57AA5:sub_FFF57AA5
  FFF6F3C5  6101              cmp     #0, r1
  FFF6F3C7  2112              bne.b   loc_FFF6F3D9  ; XREF OUT: 0xFFF6F3D9:loc_FFF6F3D9
  FFF6F3C9  FB12BC270000      mov.l   #byte_27BC, r1  ; XREF OUT: 0x000027BC:byte_27BC
  FFF6F3CF  FB2294160100      mov.l   #byte_11694, r2  ; XREF OUT: 0x00011694:byte_11694
  FFF6F3D5  6683              mov.l   #8, r3
  FFF6F3D7  7F8F              smovf
loc_FFF6F3D9:
  ; XREF IN: 0xFFF6F3C7(Code_Near_Jump)
  FFF6F3D9  FB12C4270000      mov.l   #byte_27C4, r1  ; XREF OUT: 0x000027C4:byte_27C4
  FFF6F3DF  FB228C160100      mov.l   #byte_1168C, r2  ; XREF OUT: 0x0001168C:byte_1168C
  FFF6F3E5  6683              mov.l   #8, r3
  FFF6F3E7  7F8F              smovf
loc_FFF6F3E9:
  ; XREF IN: 0xFFF6F3B9(Code_Near_Jump)
  FFF6F3E9  02                rts
