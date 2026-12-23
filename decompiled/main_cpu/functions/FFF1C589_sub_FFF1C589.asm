; ============================================================================
; Function: sub_FFF1C589
; Address:  0xFFF1C589 - 0xFFF1C5D5 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B954 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF1C589:
  ; XREF IN: 0xFFF1B954(Code_Near_Call)
  FFF1C589  FB22F7AA0000      mov.l   #byte_AAF7, r2  ; XREF OUT: 0x0000AAF7:byte_AAF7
  FFF1C58F  FB52B6B50000      mov.l   #byte_B5B6, r5  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1C595  F82400            mov.b   #0, [r2]
  FFF1C598  715402            add     #2, r5, r4
  FFF1C59B  FB3E288008        mov.l   #WDT_TCSR_WINA, r3  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF1C5A0  F441              btst    #1, [r4].b
  FFF1C5A2  10                beq.s   loc_FFF1C5AA  ; XREF OUT: 0xFFF1C5AA:loc_FFF1C5AA
  FFF1C5A3  F445              btst    #5, [r4].b
  FFF1C5A5  15                beq.s   loc_FFF1C5AA  ; XREF OUT: 0xFFF1C5AA:loc_FFF1C5AA
  FFF1C5A6  F456              btst    #6, [r5].b
  FFF1C5A8  211A              bne.b   loc_FFF1C5C2  ; XREF OUT: 0xFFF1C5C2:loc_FFF1C5C2
loc_FFF1C5AA:
  ; XREF IN: 0xFFF1C5A2(Code_Near_Jump), 0xFFF1C5A5(Code_Near_Jump)
  FFF1C5AA  F53703            btst    #7, 3[r3].b
  FFF1C5AD  11                beq.s   loc_FFF1C5B6  ; XREF OUT: 0xFFF1C5B6:loc_FFF1C5B6
  FFF1C5AE  5A356142          movu.b  4261h[r3], r5
  FFF1C5B2  6105              cmp     #0, r5
  FFF1C5B4  200E              beq.b   loc_FFF1C5C2  ; XREF OUT: 0xFFF1C5C2:loc_FFF1C5C2
loc_FFF1C5B6:
  ; XREF IN: 0xFFF1C5AD(Code_Near_Jump)
  FFF1C5B6  FB52A8B50000      mov.l   #byte_B5A8, r5  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF1C5BC  5855              movu.b  [r5], r5
  FFF1C5BE  6135              cmp     #3, r5
  FFF1C5C0  2114              bne.b   loc_FFF1C5D4  ; XREF OUT: 0xFFF1C5D4:loc_FFF1C5D4
loc_FFF1C5C2:
  ; XREF IN: 0xFFF1C5A8(Code_Near_Jump), 0xFFF1C5B4(Code_Near_Jump)
  FFF1C5C2  F939011F5A        mov.w   #5A1Fh, 2[r3]
  FFF1C5C7  F9390100A5        mov.w   #-5B00h, 2[r3]
  FFF1C5CC  FA34614202        mov.b   #2, 4261h[r3]
  FFF1C5D1  F82401            mov.b   #1, [r2]
loc_FFF1C5D4:
  ; XREF IN: 0xFFF1C5C0(Code_Near_Jump)
  FFF1C5D4  02                rts
