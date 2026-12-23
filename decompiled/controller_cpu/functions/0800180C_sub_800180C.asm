; ============================================================================
; Function: sub_800180C
; Address:  0x0800180C - 0x0800185C (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0x0800186E (sub_8001868) [Code_Near_Call]
;   <- 0x0800187A (sub_8001868) [Code_Near_Jump]
; Callees (4):
;   -> 0x080016CC (sub_80016C4) [Code_Near_Call]
;   -> 0x0800175E (sub_800175E) [Code_Near_Call]
;   -> 0x080016F0 (sub_80016F0) [Code_Near_Call]
;   -> 0x080016DC (sub_80016DC) [Code_Near_Call]
; ============================================================================

sub_800180C:
  ; XREF IN: 0x0800186E(Code_Near_Call), 0x0800187A(Code_Near_Jump)
  0800180C  70B5              PUSH    {R4-R6,LR}
  0800180E  0446              MOV     R4, R0
  08001810  0E46              MOV     R6, R1
  08001812  0025              MOVS    R5, #0
  08001814  1948              LDR     R0, =dword_20000808  ; XREF OUT: 0x0800187C:off_800187C, 0x20000808:dword_20000808
  08001816  0068              LDR     R0, [R0]  ; XREF OUT: 0x20000808:dword_20000808
  08001818  1948              LDR     R0, =dword_2000080C  ; XREF OUT: 0x08001880:off_8001880, 0x2000080C:dword_2000080C
  0800181A  0068              LDR     R0, [R0]  ; XREF OUT: 0x2000080C:dword_2000080C
  0800181C  FFF756FF          BL      loc_80016CC  ; XREF OUT: 0x080016CC:loc_80016CC
  08001820  3420              MOVS    R0, #0x34 ; '4'
  08001822  FFF79CFF          BL      sub_800175E  ; XREF OUT: 0x0800175E:sub_800175E
  08001826  761C              ADDS    R6, R6, #1
loc_8001828:
  ; XREF IN: 0x08001848(Code_Near_Jump)
  08001828  A6F50066          SUB.W   R6, R6, #0x800
  0800182C  3046              MOV     R0, R6
  0800182E  06F50061          ADD.W   R1, R6, #0x800
loc_8001832:
  ; XREF IN: 0x08001854(Code_Near_Jump)
  08001832  50F8042B          LDR.W   R2, [R0],#4
  08001836  12F1010F          CMN.W   R2, #1
  0800183A  0AD0              BEQ     loc_8001852  ; XREF OUT: 0x08001852:loc_8001852
  0800183C  3046              MOV     R0, R6
  0800183E  FFF757FF          BL      sub_80016F0  ; XREF OUT: 0x080016F0:sub_80016F0
  08001842  0428              CMP     R0, #4
  08001844  08D1              BNE     loc_8001858  ; XREF OUT: 0x08001858:loc_8001858
loc_8001846:
  ; XREF IN: 0x08001856(Code_Near_Jump)
  08001846  B442              CMP     R4, R6
  08001848  EED1              BNE     loc_8001828  ; XREF OUT: 0x08001828:loc_8001828
loc_800184A:
  ; XREF IN: 0x0800185A(Code_Near_Jump)
  0800184A  FFF747FF          BL      sub_80016DC  ; XREF OUT: 0x080016DC:sub_80016DC
  0800184E  2846              MOV     R0, R5
  08001850  70BD              POP     {R4-R6,PC}
loc_8001852:
  ; XREF IN: 0x0800183A(Code_Near_Jump)
  08001852  8142              CMP     R1, R0
  08001854  EDD1              BNE     loc_8001832  ; XREF OUT: 0x08001832:loc_8001832
  08001856  F6E7              B       loc_8001846  ; XREF OUT: 0x08001846:loc_8001846
loc_8001858:
  ; XREF IN: 0x08001844(Code_Near_Jump)
  08001858  0125              MOVS    R5, #1
  0800185A  F6E7              B       loc_800184A  ; XREF OUT: 0x0800184A:loc_800184A
