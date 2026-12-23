; ============================================================================
; Function: sub_FFF3DEA3
; Address:  0xFFF3DEA3 - 0xFFF3DEA8 (size=45 bytes, chunks=2)
; Callers (4):
;   <- 0xFFF1BE1C (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF28E07 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F84 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290E9 (sub_FFF28FBC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E140 (sub_FFF3E140) [Code_Near_Call]
;   -> 0xFFF40486 (sub_FFF40486) [Code_Near_Call]
;   -> 0xFFF3DE64 (sub_FFF3DE64) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3DEA3..0xFFF3DEA8 ---
sub_FFF3DEA3:
  ; XREF IN: 0xFFF1BE1C(Code_Near_Call), 0xFFF28E07(Code_Near_Call), 0xFFF28F84(Code_Near_Call), 0xFFF290E9(Code_Near_Call)
  FFF3DEA3  39C1FF            bsr.w   sub_FFF3DE64  ; XREF OUT: 0xFFF3DE64:sub_FFF3DE64
  FFF3DEA6  2ED5              bra.b   loc_FFF3DE7B  ; XREF OUT: 0xFFF3DE7B:loc_FFF3DE7B
; --- Chunk 0xFFF3DE7B..0xFFF3DEA3 ---
loc_FFF3DE7B:
  ; XREF IN: 0xFFF3DEA6(Code_Near_Jump)
  FFF3DE7B  7EA6              push.l  r6
  FFF3DE7D  FB6E11C008        mov.l   #byte_8C011, r6  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3DE82  F56140            btst    #1, 40h[r6].b
  FFF3DE85  211B              bne.b   loc_FFF3DEA0  ; XREF OUT: 0xFFF3DEA0:loc_FFF3DEA0
loc_FFF3DE87:
  ; XREF IN: 0xFFF3DE94(Code_Near_Jump)
  FFF3DE87  39B902            bsr.w   sub_FFF3E140  ; XREF OUT: 0xFFF3E140:sub_FFF3E140
  FFF3DE8A  754199            mov.l   #-67h, r1
  FFF3DE8D  05F92500          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
loc_FFF3DE91:
  ; XREF IN: 0xFFF3DE9E(Code_Near_Jump)
  FFF3DE91  F56140            btst    #1, 40h[r6].b
  FFF3DE94  20F3              beq.b   loc_FFF3DE87  ; XREF OUT: 0xFFF3DE87:loc_FFF3DE87
  FFF3DE96  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3DE9B  F5507A            btst    #0, 7Ah[r5].b
  FFF3DE9E  20F3              beq.b   loc_FFF3DE91  ; XREF OUT: 0xFFF3DE91:loc_FFF3DE91
loc_FFF3DEA0:
  ; XREF IN: 0xFFF3DE85(Code_Near_Jump)
  FFF3DEA0  3F6601            rtsd    #4, r6-r6
