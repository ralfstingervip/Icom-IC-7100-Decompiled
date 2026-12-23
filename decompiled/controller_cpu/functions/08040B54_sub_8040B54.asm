; ============================================================================
; Function: sub_8040B54
; Address:  0x08040B54 - 0x08040BB2 (size=94 bytes, chunks=1)
; Callers (2):
;   <- 0x0803310E (sub_803310C) [Code_Near_Jump]
;   <- 0x08040F5E (sub_8040EF8) [Code_Near_Call]
; ============================================================================

sub_8040B54:
  ; XREF IN: 0x0803310E(Code_Near_Jump), 0x08040F5E(Code_Near_Call)
  08040B54  4018              ADDS    R0, R0, R1
  08040B56  10F00303          ANDS.W  R3, R0, #3
  08040B5A  08D0              BEQ     loc_8040B6E  ; XREF OUT: 0x08040B6E:loc_8040B6E
  08040B5C  C91A              SUBS    R1, R1, R3
  08040B5E  1FD3              BCC     loc_8040BA0  ; XREF OUT: 0x08040BA0:loc_8040BA0
  08040B60  DB07              LSLS    R3, R3, #0x1F
  08040B62  48BF              IT MI
  08040B64  00F8012D          STRBMI.W R2, [R0,#-1]!
  08040B68  28BF              IT CS
  08040B6A  20F8022D          STRHCS.W R2, [R0,#-2]!
loc_8040B6E:
  ; XREF IN: 0x08040B5A(Code_Near_Jump)
  08040B6E  1300              MOVS    R3, R2
  08040B70  30B4              PUSH    {R4,R5}
  08040B72  1446              MOV     R4, R2
  08040B74  1546              MOV     R5, R2
loc_8040B76:
  ; XREF IN: 0x08040B7E(Code_Near_Jump)
  08040B76  1039              SUBS    R1, #0x10
  08040B78  28BF              IT CS
  08040B7A  20E93C00          STMDBCS.W R0!, {R2-R5}
  08040B7E  FAD8              BHI     loc_8040B76  ; XREF OUT: 0x08040B76:loc_8040B76
  08040B80  4907              LSLS    R1, R1, #0x1D
  08040B82  28BF              IT CS
  08040B84  20E90C00          STMDBCS.W R0!, {R2,R3}
  08040B88  48BF              IT MI
  08040B8A  40F8042D          STRMI.W R2, [R0,#-4]!
  08040B8E  8900              LSLS    R1, R1, #2
  08040B90  28BF              IT CS
  08040B92  20F8022D          STRHCS.W R2, [R0,#-2]!
  08040B96  48BF              IT MI
  08040B98  00F8012D          STRBMI.W R2, [R0,#-1]!
  08040B9C  30BC              POP     {R4,R5}
  08040B9E  7047              BX      LR
loc_8040BA0:
  ; XREF IN: 0x08040B5E(Code_Near_Jump)
  08040BA0  C918              ADDS    R1, R1, R3
  08040BA2  18BF              IT NE
  08040BA4  00F8012D          STRBNE.W R2, [R0,#-1]!
  08040BA8  CB07              LSLS    R3, R1, #0x1F
  08040BAA  28BF              IT CS
  08040BAC  00F8012D          STRBCS.W R2, [R0,#-1]!
  08040BB0  7047              BX      LR
