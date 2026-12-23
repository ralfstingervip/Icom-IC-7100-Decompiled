; ============================================================================
; Function: sub_FFF006F9
; Address:  0xFFF006F9 - 0xFFF00774 (size=123 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00522 (sub_FFF004E6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00C2A (sub_FFF00C2A) [Code_Near_Call]
; ============================================================================

sub_FFF006F9:
  ; XREF IN: 0xFFF00522(Code_Near_Call)
  FFF006F9  6E67              pushm   r6-r7
  FFF006FB  FB42AC350100      mov.l   #byte_135AC, r4  ; XREF OUT: 0x000135AC:byte_135AC
  FFF00701  F842960DF0FF      mov.l   #sub_FFF00D96, [r4]  ; XREF OUT: 0xFFF00D96:sub_FFF00D96
  FFF00707  FB426917F0FF      mov.l   #unk_FFF01769, r4  ; XREF OUT: 0xFFF01769:unk_FFF01769
  FFF0070D  5843              movu.b  [r4], r3
  FFF0070F  FB2209360100      mov.l   #byte_13609, r2  ; XREF OUT: 0x00013609:byte_13609
  FFF00715  FB12C4340100      mov.l   #byte_134C4, r1  ; XREF OUT: 0x000134C4:byte_134C4
  FFF0071B  050F0500          bsr.a   sub_FFF00C2A  ; XREF OUT: 0xFFF00C2A:sub_FFF00C2A
  FFF0071F  FB426917F0FF      mov.l   #unk_FFF01769, r4  ; XREF OUT: 0xFFF01769:unk_FFF01769
  FFF00725  5843              movu.b  [r4], r3
  FFF00727  FB2209360100      mov.l   #byte_13609, r2  ; XREF OUT: 0x00013609:byte_13609
  FFF0072D  FB12CC340100      mov.l   #byte_134CC, r1  ; XREF OUT: 0x000134CC:byte_134CC
  FFF00733  05F70400          bsr.a   sub_FFF00C2A  ; XREF OUT: 0xFFF00C2A:sub_FFF00C2A
  FFF00737  FB526F17F0FF      mov.l   #unk_FFF0176F, r5  ; XREF OUT: 0xFFF0176F:unk_FFF0176F
  FFF0073D  585F              movu.b  [r5], r15
  FFF0073F  FB42C0340100      mov.l   #byte_134C0, r4  ; XREF OUT: 0x000134C0:byte_134C0
  FFF00745  6601              mov.l   #0, r1
  FFF00747  FB5206360100      mov.l   #byte_13606, r5  ; XREF OUT: 0x00013606:byte_13606
  FFF0074D  FB2205360100      mov.l   #byte_13605, r2  ; XREF OUT: 0x00013605:byte_13605
  FFF00753  FB3204360100      mov.l   #byte_13604, r3  ; XREF OUT: 0x00013604:byte_13604
  FFF00759  6607              mov.l   #0, r7
  FFF0075B  6606              mov.l   #0, r6
  FFF0075D  2E10              bra.b   loc_FFF0076D  ; XREF OUT: 0xFFF0076D:loc_FFF0076D
loc_FFF0075F:
  ; XREF IN: 0xFFF0076F(Code_Near_Jump)
  FFF0075F  FD2036            mov.b   r6, [r3+]
  FFF00762  FD2026            mov.b   r6, [r2+]
  FFF00765  FD2056            mov.b   r6, [r5+]
  FFF00768  FD2247            mov.l   r7, [r4+]
  FFF0076B  6211              add     #1, r1
loc_FFF0076D:
  ; XREF IN: 0xFFF0075D(Code_Near_Jump)
  FFF0076D  47F1              cmp     r15, r1
  FFF0076F  29F0              blt.b   loc_FFF0075F  ; XREF OUT: 0xFFF0075F:loc_FFF0075F
  FFF00771  3F6702            rtsd    #8, r6-r7
