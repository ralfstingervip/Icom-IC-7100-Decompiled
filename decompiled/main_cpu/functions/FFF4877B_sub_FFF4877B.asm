; ============================================================================
; Function: sub_FFF4877B
; Address:  0xFFF4877B - 0xFFF487BF (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECE9 (sub_FFF4EBC0) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF260C0 (sub_FFF260C0) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF4877B:
  ; XREF IN: 0xFFF4ECE9(Code_Near_Jump)
  FFF4877B  FB1227DD0000      mov.l   #byte_DD27, r1  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF48781  5813              movu.b  [r1], r3
  FFF48783  FB2229DD0000      mov.l   #byte_DD29, r2  ; XREF OUT: 0x0000DD29:byte_DD29
  FFF48789  4423              cmp     [r2], r3
  FFF4878B  200F              beq.b   loc_FFF4879A  ; XREF OUT: 0xFFF4879A:loc_FFF4879A
  FFF4878D  C323              mov.b   r3, [r2]
  FFF4878F  6113              cmp     #1, r3
  FFF48791  1D                bne.s   loc_FFF48796  ; XREF OUT: 0xFFF48796:loc_FFF48796
  FFF48792  052ED9FD          bsr.a   sub_FFF260C0  ; XREF OUT: 0xFFF260C0:sub_FFF260C0
loc_FFF48796:
  ; XREF IN: 0xFFF48791(Code_Near_Jump)
  FFF48796  05725600          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF4879A:
  ; XREF IN: 0xFFF4878B(Code_Near_Jump)
  FFF4879A  FB1227DD0000      mov.l   #byte_DD27, r1  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF487A0  B01C              movu.b  1[r1], r4
  FFF487A2  FB2229DD0000      mov.l   #byte_DD29, r2  ; XREF OUT: 0x0000DD29:byte_DD29
  FFF487A8  452401            cmp     1[r2], r4
  FFF487AB  2013              beq.b   loc_FFF487BE  ; XREF OUT: 0xFFF487BE:loc_FFF487BE
  FFF487AD  C5120101          mov.b   1[r1], 1[r2]
  FFF487B1  B02D              movu.b  1[r2], r5
  FFF487B3  6105              cmp     #0, r5
  FFF487B5  1D                bne.s   loc_FFF487BA  ; XREF OUT: 0xFFF487BA:loc_FFF487BA
  FFF487B6  050AD9FD          bsr.a   sub_FFF260C0  ; XREF OUT: 0xFFF260C0:sub_FFF260C0
loc_FFF487BA:
  ; XREF IN: 0xFFF487B5(Code_Near_Jump)
  FFF487BA  044E5600          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF487BE:
  ; XREF IN: 0xFFF487AB(Code_Near_Jump)
  FFF487BE  02                rts
