; ============================================================================
; Function: sub_8001152
; Address:  0x08001152 - 0x08001174 (size=34 bytes, chunks=1)
; Callers (3):
;   <- 0x0800143E (sub_8001348) [Code_Near_Call]
;   <- 0x08001506 (sub_8001348) [Code_Near_Call]
;   <- 0x08001576 (sub_800151A) [Code_Near_Call]
; Callees (1):
;   -> 0x08001136 (sub_8001136) [Code_Near_Call]
; ============================================================================

sub_8001152:
  ; XREF IN: 0x0800143E(Code_Near_Call), 0x08001506(Code_Near_Call), 0x08001576(Code_Near_Call)
  08001152  80B5              PUSH    {R7,LR}
  08001154  4520              MOVS    R0, #0x45 ; 'E'
  08001156  FFF7EEFF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  0800115A  5220              MOVS    R0, #0x52 ; 'R'
  0800115C  FFF7EBFF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  08001160  5220              MOVS    R0, #0x52 ; 'R'
  08001162  FFF7E8FF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  08001166  4F20              MOVS    R0, #0x4F ; 'O'
  08001168  FFF7E5FF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  0800116C  5220              MOVS    R0, #0x52 ; 'R'
  0800116E  FFF7E2FF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
loc_8001172:
  ; XREF IN: 0x08001172(Code_Near_Jump)
  08001172  FEE7              B       loc_8001172  ; XREF OUT: 0x08001172:loc_8001172
