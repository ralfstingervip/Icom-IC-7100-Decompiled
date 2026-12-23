; ============================================================================
; Function: sub_804500C
; Address:  0x0804500C - 0x0804502A (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0x0803E54A (sub_803E4F4) [Code_Near_Call]
;   <- 0x0803E5E2 (sub_803E570) [Code_Near_Call]
; ============================================================================

sub_804500C:
  ; XREF IN: 0x0803E54A(Code_Near_Call), 0x0803E5E2(Code_Near_Call)
  0804500C  1428              CMP     R0, #0x14
  0804500E  0BD2              BCS     locret_8045028  ; XREF OUT: 0x08045028:locret_8045028
  08045010  104B              LDR     R3, =unk_20001EC8  ; XREF OUT: 0x08045054:off_8045054, 0x20001EC8:unk_20001EC8
  08045012  4FF0000C          MOV.W   R12, #0
  08045016  00F803C0          STRB.W  R12, [R0,R3]
  0804501A  0F4B              LDR     R3, =unk_20001EDC  ; XREF OUT: 0x08045058:off_8045058, 0x20001EDC:unk_20001EDC
  0804501C  C254              STRB    R2, [R0,R3]
  0804501E  0F4A              LDR     R2, =unk_20001EF0  ; XREF OUT: 0x0804505C:off_804505C, 0x20001EF0:unk_20001EF0
  08045020  8154              STRB    R1, [R0,R2]
  08045022  1449              LDR     R1, =unk_20001EB4  ; XREF OUT: 0x08045074:off_8045074, 0x20001EB4:unk_20001EB4
  08045024  00F801C0          STRB.W  R12, [R0,R1]
locret_8045028:
  ; XREF IN: 0x0804500E(Code_Near_Jump)
  08045028  7047              BX      LR
