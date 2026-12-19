`default_nettype none
module decode #(
  parameter WIDTH = 32,
  parameter LOG_WIDTH = 5
  )
  (
    input wire clk,
    input wire rst,
    input wire [WIDTH - 1:0] instruction,
    output logic [WIDTH - 1:0] rSrc1,
    output logic [WIDTH - 1:0] rSrc2, 
    output logic 
    output logic [itype?] iType,
    output logic [optype] opType
  );

  typdef enum logic [3:0] {LUI, AUIPC, JAL, JALR, BRANCH, LOAD, STORE, OP_IMM, OP, MISC, SYSTEM} opcodes;
  typdef enum logic [2:]

  logic [6:0] funct7;
  logic [2:0] funct3;
  logic [6:0] opcode;
  logic [4:0] rs1,rs2, rd;
  logic [31:0] iImm, sImm, bImm, uImm, jImm;
  always_comb begin 
    funct7 = instruction[31:25];
    funct3 = instruction[14:12];
    opcode = instruction[6:0];
    rs1 = instruction[19:15];
    rs2 = instruction[24:20];
    iImm = {{20{instruction[31]}},instruction[31:20]};
    sImm = {{20{instruction[31]}},instruction[31:25],instruction[11:7]};
    bImm = {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0};
    uImm = {instruction[31:12], 12'b0};
    jImm = {{11{instruction[31]}}, instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1;b0};
  end
  //deciphering type into risu types
  //r type 
  always_ff @ (posedge clk) begin 
    if(rst) begin 

    end
    else begin 
      case(opcode) 
        //LUI
        7'b0110111: begin 

        end
        //AUIPC
        7'b0010111: begin 

        end
        //JAL 
        7'b1101111: begin 

        end
        //JALR 
        7'b1100111: begin 

        end
        //BRANCHC 
        7'b1100011: begin 
          case(funct3) 
            //BEQ
            3'b000: begin 

            end
            //BNE
            3'b001: begin 

            end
            //BLT
            3'b100: begin

            end
            //BGE
            3'b101: begin 
          
            end
            //BLTU 
            3'b110: begin 

            end
            //BGEU
            3'b111: begin 
              
            end
          endcase

        end
        //LOAD
        7'b0000011: begin 
          case(funct3) 
            //LB
            3'b000: begin 

            end
            //LH
            3'b001: begin 

            end
            //LW
            3'b010: begin 

            end
            //LBU
            3'b100: begin 
            
            end
            //LHU
            3'b101: begin 

            end
          endcase
        end
        //Store
        7'b0100011: begin 
          case(funct3) 
            //SB
            3'b000: begin 

            end
            //SH 
            3'b001: begin 

            end
            //SW
            3'b010: begin 

            end
          endcase

        end
        //OPIMM
        7'b0010011: begin 
          case(funct3) 
            
            //ADDI
            3'b000: begin 

            end
            //SLTI
            3'b010: begin 

            end
            //SLTIU
            3'b011: begin 

            end
            //XORI
            3'b100: begin 

            end
            // ori
            3'b110: begin 
              
            end
            //andi
            3'b111:begin  

            end
            //SL
            3'b001: begin 
              case(funct7) 
                //SRLI
                7'b0000000: begin 

                end
              endcase
            end
            //SR
            3'b101: begin 
              case(funct7) 
                //SRLI
                7'b0000000: begin 

                end
                //SRAI
                7'b0100000: begin 

                end
              endcase
            end
          endcase

        end
        //OP 
        7'b0110011: begin 
          case(funct3) begin 
            //ADD
            3'b000: begin 
              case(funct7) 
                //add 
                7'b0000000: begin 
                  
                end
                //sub
                7'b0100000: begin 

                end
                //mul
                7'b0000001: begin 
                
                end
                default:
              endcase

            end
            //sll
            3'b001: begin 
              case(funct7) 
                7'b0000000: begin 
                end
                //mulh
                7'b0000001: begin

                end
                default:
              endcase

            end
            //slt
            3'b010: begin 
              case(funct7) 
                7'b0000000: begin 

                end
                //mulhsu
                7'b0000001: begin 

                end
                default:
              endcase

            end
            //sltu 
            3'b011: begin 
              case(funct7) 
                7'b0000000: begin

                end
                //mulhu
                7'b0000001: begin 

                end
                default:
              endcase

            end
            //xor
            3'b100: begin 
              case(funct7) 
                7'b0000000: begin 

                end
                //div
                7'b0000001: begin 

                end
                default:
              endcase

            end
            //srl 
            3'b101: begin 
              case(funct7) 
                //srl
                7'b0000000: begin 

                end
                //sra 
                7'b0100000: begin 

                end
                //divu
                7'b0000001: begin 

                end
                default:
              endcase

            end
            //or
            3'b110: begin 
              case(funct7) 
                7'b0000000: begin 
                  
                end
                //rem
                7'b0000001: begin 

                end
                default:
              endcase

            end
            // and 
            3'b111: begin 
              case(funct7) 
                7'b0000000: begin 

                end 
                //remu
                7'b0000001: begin 

                end
                default:
              endcase
           end
          end

        end
        // MISC-MEM
        7'0001111: begin 
          case(funct3) 
            // FENCE
            3'b000: begin 

            end
            //FENCEI
            3'b001: begin 

            end
          endcase

        end
        //SYSTEM
        7'b1110011: begin 
          case(funct3) begin 
            //ECALL
            3'b000: begin 
            
            end
            //CSRRW
            3'b001: begin 

            end 
            //CSRRS
            3'b010: begin 

            end
            //CSRRC
            3'b011: begin 

            end
            //CSRRWI
            3'b101: begin 

            end
            //CSRRSI
            3'b110: begin 

            end
            //CSRRCI
            3'b111: begin 

            end
          end
        end
        default: 

      endcase
    end
  end
endmodule 
`default_nettype wire
