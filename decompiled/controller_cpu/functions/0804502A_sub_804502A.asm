; ============================================================================
; Function: sub_804502A
; Address:  0x0804502A - 0x08045044 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0803E4CE (sub_803E438) [Code_Near_Call]
; ============================================================================

sub_804502A:
  ; XREF IN: 0x0803E4CE(Code_Near_Call)
  0804502A  1428              CMP     R0, #0x14
  0804502C  09D2              BCS     locret_8045042  ; XREF OUT: 0x08045042:locret_8045042
  0804502E  0949              LDR     R1, =unk_20001EC8  ; XREF OUT: 0x08045054:off_8045054, 0x20001EC8:unk_20001EC8
  08045030  FF22              MOVS    R2, #0xFF
  08045032  4254              STRB    R2, [R0,R1]
  08045034  0849              LDR     R1, =unk_20001EDC  ; XREF OUT: 0x08045058:off_8045058, 0x20001EDC:unk_20001EDC
  08045036  0022              MOVS    R2, #0
  08045038  4254              STRB    R2, [R0,R1]
  0804503A  0849              LDR     R1, =unk_20001EF0  ; XREF OUT: 0x0804505C:off_804505C, 0x20001EF0:unk_20001EF0
  0804503C  4254              STRB    R2, [R0,R1]
  0804503E  0D49              LDR     R1, =unk_20001EB4  ; XREF OUT: 0x08045074:off_8045074, 0x20001EB4:unk_20001EB4
  08045040  4254              STRB    R2, [R0,R1]
locret_8045042:
  ; XREF IN: 0x0804502C(Code_Near_Jump)
  08045042  7047              BX      LR
