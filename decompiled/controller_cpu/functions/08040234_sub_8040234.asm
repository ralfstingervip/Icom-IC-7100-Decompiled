; ============================================================================
; Function: sub_8040234
; Address:  0x08040234 - 0x080402C2 (size=142 bytes, chunks=1)
; Callers (12):
;   <- 0x08034F9E (sub_8034ED4) [Code_Near_Call]
;   <- 0x0803513C (sub_8035074) [Code_Near_Call]
;   <- 0x08035F1A (sub_8035E50) [Code_Near_Call]
;   <- 0x08036064 (sub_8035E50) [Code_Near_Call]
;   <- 0x0803647A (sub_8036142) [Code_Near_Call]
;   <- 0x08037856 (sub_8036142) [Code_Near_Call]
;   <- 0x08037966 (sub_8036142) [Code_Near_Call]
;   <- 0x08037AEA (sub_8036142) [Code_Near_Call]
;   <- 0x08037C52 (sub_8036142) [Code_Near_Call]
;   <- 0x080382C6 (sub_8036142) [Code_Near_Call]
;   <- 0x080388D6 (sub_8036142) [Code_Near_Call]
;   <- 0x0803A268 (sub_803A12C) [Code_Near_Call]
; Callees (4):
;   -> 0x0803A884 (sub_803A884) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FC9C (sub_802FC9C) [Code_Near_Call]
;   -> 0x0804044A (sub_80403BE) [Code_Near_Jump]
; ============================================================================

sub_8040234:
  ; XREF IN: 0x08034F9E(Code_Near_Call), 0x0803513C(Code_Near_Call), 0x08035F1A(Code_Near_Call), 0x08036064(Code_Near_Call), 0x0803647A(Code_Near_Call), 0x08037856(Code_Near_Call), 0x08037966(Code_Near_Call), 0x08037AEA(Code_Near_Call), ... (+4)
  08040234  00B5              PUSH    {LR}
  08040236  85B0              SUB     SP, SP, #0x14
  08040238  A422              MOVS    R2, #0xA4
  0804023A  8DF80820          STRB.W  R2, [SP,#0x18+var_10]
  0804023E  0F22              MOVS    R2, #0xF
  08040240  8DF80920          STRB.W  R2, [SP,#0x18+var_F]
  08040244  0622              MOVS    R2, #6
  08040246  8DF80A20          STRB.W  R2, [SP,#0x18+var_E]
  0804024A  7122              MOVS    R2, #0x71 ; 'q'
  0804024C  8DF80B20          STRB.W  R2, [SP,#0x18+var_D]
  08040250  0022              MOVS    R2, #0
  08040252  0092              STR     R2, [SP,#0x18+var_18]
  08040254  0123              MOVS    R3, #1
  08040256  0A46              MOV     R2, R1
  08040258  0146              MOV     R1, R0
  0804025A  02A8              ADD     R0, SP, #0x18+var_10
  0804025C  FAF712FB          BL      sub_803A884  ; XREF OUT: 0x0803A884:sub_803A884
  08040260  AB20              MOVS    R0, #0xAB
  08040262  8DF80800          STRB.W  R0, [SP,#0x18+var_10]
  08040266  0F20              MOVS    R0, #0xF
  08040268  8DF80900          STRB.W  R0, [SP,#0x18+var_F]
  0804026C  1D20              MOVS    R0, #0x1D
  0804026E  8DF80A00          STRB.W  R0, [SP,#0x18+var_E]
  08040272  2720              MOVS    R0, #0x27 ; '''
  08040274  8DF80B00          STRB.W  R0, [SP,#0x18+var_D]
  08040278  2A21              MOVS    R1, #0x2A ; '*'
  0804027A  02A8              ADD     R0, SP, #0x18+var_10
  0804027C  FAF706F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08040280  0123              MOVS    R3, #1
  08040282  9CA2              ADR     R2, unk_80404F4  ; XREF OUT: 0x080404F4:unk_80404F4
  08040284  1D21              MOVS    R1, #0x1D
  08040286  B420              MOVS    R0, #0xB4
  08040288  EFF708FD          BL      sub_802FC9C  ; XREF OUT: 0x0802FC9C:sub_802FC9C
  0804028C  AB20              MOVS    R0, #0xAB
  0804028E  8DF80800          STRB.W  R0, [SP,#0x18+var_10]
  08040292  3B20              MOVS    R0, #0x3B ; ';'
  08040294  8DF80900          STRB.W  R0, [SP,#0x18+var_F]
  08040298  1D20              MOVS    R0, #0x1D
  0804029A  8DF80A00          STRB.W  R0, [SP,#0x18+var_E]
  0804029E  2720              MOVS    R0, #0x27 ; '''
  080402A0  8DF80B00          STRB.W  R0, [SP,#0x18+var_D]
  080402A4  2A21              MOVS    R1, #0x2A ; '*'
  080402A6  02A8              ADD     R0, SP, #0x18+var_10
  080402A8  FAF7F0F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080402AC  0123              MOVS    R3, #1
  080402AE  92A2              ADR     R2, unk_80404F8  ; XREF OUT: 0x080404F8:unk_80404F8
  080402B0  4921              MOVS    R1, #0x49 ; 'I'
  080402B2  B420              MOVS    R0, #0xB4
  080402B4  EFF7F2FC          BL      sub_802FC9C  ; XREF OUT: 0x0802FC9C:sub_802FC9C
  080402B8  AB20              MOVS    R0, #0xAB
  080402BA  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  080402BE  6920              MOVS    R0, #0x69 ; 'i'
  080402C0  C3E0              B       loc_804044A  ; XREF OUT: 0x0804044A:loc_804044A
