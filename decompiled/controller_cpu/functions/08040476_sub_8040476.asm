; ============================================================================
; Function: sub_8040476
; Address:  0x08040476 - 0x080404A6 (size=48 bytes, chunks=1)
; Callers (2):
;   <- 0x08044114 (sub_8043F1C) [Code_Near_Call]
;   <- 0x0804413E (sub_8043F1C) [Code_Near_Call]
; Callees (2):
;   -> 0x08040120 (sub_8040120) [Code_Near_Jump]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Jump]
; ============================================================================

sub_8040476:
  ; XREF IN: 0x08044114(Code_Near_Call), 0x0804413E(Code_Near_Call)
  08040476  18B4              PUSH    {R3,R4}
  08040478  1446              MOV     R4, R2
  0804047A  1A46              MOV     R2, R3
  0804047C  0129              CMP     R1, #1
  0804047E  02D1              BNE     loc_8040486  ; XREF OUT: 0x08040486:loc_8040486
  08040480  2146              MOV     R1, R4
  08040482  18BC              POP     {R3,R4}
  08040484  4CE6              B       sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
loc_8040486:
  ; XREF IN: 0x0804047E(Code_Near_Jump)
  08040486  012C              CMP     R4, #1
  08040488  0BD1              BNE     loc_80404A2  ; XREF OUT: 0x080404A2:loc_80404A2
  0804048A  0023              MOVS    R3, #0
  0804048C  1B4A              LDR     R2, =unk_804CF38  ; XREF OUT: 0x080404FC:off_80404FC, 0x0804CF38:unk_804CF38
  0804048E  4178              LDRB    R1, [R0,#1]
  08040490  491C              ADDS    R1, R1, #1
  08040492  C9B2              UXTB    R1, R1
  08040494  0078              LDRB    R0, [R0]
  08040496  401C              ADDS    R0, R0, #1
  08040498  C0B2              UXTB    R0, R0
  0804049A  01B0              ADD     SP, SP, #4
  0804049C  10BC              POP     {R4}
  0804049E  FBF7EBBD          B.W     sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80404A2:
  ; XREF IN: 0x08040488(Code_Near_Jump)
  080404A2  11BC              POP     {R0,R4}
  080404A4  7047              BX      LR
