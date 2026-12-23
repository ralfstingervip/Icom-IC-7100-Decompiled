; ============================================================================
; Function: sub_FFF0E9E5
; Address:  0xFFF0E9E5 - 0xFFF0EA22 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD4B (sub_FFF1B9B1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0EF25 (sub_FFF0EF25) [Code_Near_Call]
;   -> 0xFFF0E7D4 (sub_FFF0E7D4) [Code_Near_Call]
;   -> 0xFFF0E9BD (sub_FFF0E9BD) [Code_Near_Call]
;   -> 0xFFF0F17D (sub_FFF0F17D) [Code_Near_Call]
;   -> 0xFFF0EC01 (sub_FFF0EC01) [Code_Near_Jump]
; ============================================================================

sub_FFF0E9E5:
  ; XREF IN: 0xFFF1BD4B(Code_Near_Call)
  FFF0E9E5  394005            bsr.w   sub_FFF0EF25  ; XREF OUT: 0xFFF0EF25:sub_FFF0EF25
  FFF0E9E8  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0E9EE  F05E              bclr    #6, [r5].b
  FFF0E9F0  39E4FD            bsr.w   sub_FFF0E7D4  ; XREF OUT: 0xFFF0E7D4:sub_FFF0E7D4
  FFF0E9F3  39CAFF            bsr.w   sub_FFF0E9BD  ; XREF OUT: 0xFFF0E9BD:sub_FFF0E9BD
  FFF0E9F6  FB42E48C0000      mov.l   #byte_8CE4, r4  ; XREF OUT: 0x00008CE4:byte_8CE4
  FFF0E9FC  F84410            mov.b   #10h, [r4]
  FFF0E9FF  FB42E58C0000      mov.l   #byte_8CE5, r4  ; XREF OUT: 0x00008CE5:byte_8CE5
  FFF0EA05  F84400            mov.b   #0, [r4]
  FFF0EA08  397507            bsr.w   sub_FFF0F17D  ; XREF OUT: 0xFFF0F17D:sub_FFF0F17D
  FFF0EA0B  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0EA11  F04F              bclr    #7, [r4].b
  FFF0EA13  6605              mov.l   #0, r5
  FFF0EA15  804D              mov.b   r5, 1[r4]
  FFF0EA17  FB42088D0000      mov.l   #byte_8D08, r4  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0EA1D  90C5              mov.w   r5, 4[r4]
  FFF0EA1F  38E201            bra.w   sub_FFF0EC01  ; XREF OUT: 0xFFF0EC01:sub_FFF0EC01
