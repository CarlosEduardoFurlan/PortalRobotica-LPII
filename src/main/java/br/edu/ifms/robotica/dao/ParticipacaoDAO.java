package br.edu.ifms.robotica.dao;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import br.edu.ifms.robotica.model.Participacao;
import br.edu.ifms.robotica.util.Conexao;

public class ParticipacaoDAO {

	public void inserir(Participacao participacao) throws SQLException {

		String sql = "INSERT INTO participacao " + "(estudante_id, atividade_id, funcao, descricao_contribuicao) "
				+ "VALUES (?, ?, ?, ?)";

		try (Connection conexao = Conexao.conectar(); PreparedStatement stmt = conexao.prepareStatement(sql)) {

			stmt.setLong(1, participacao.getEstudanteId());
			stmt.setLong(2, participacao.getAtividadeId());
			stmt.setString(3, participacao.getFuncao());
			stmt.setString(4, participacao.getDescricaoContribuicao());

			stmt.executeUpdate();
		}
	}

	public List<Participacao> listar() throws SQLException {

		List<Participacao> participacoes = new ArrayList<>();

		String sql = "SELECT p.estudante_id, p.atividade_id, " + "p.funcao, p.descricao_contribuicao, "
				+ "e.nome AS nome_estudante, " + "a.titulo AS titulo_atividade " + "FROM participacao p "
				+ "INNER JOIN estudante e ON p.estudante_id = e.id "
				+ "INNER JOIN atividade a ON p.atividade_id = a.id " + "ORDER BY e.nome";

		try (Connection conexao = Conexao.conectar();
				PreparedStatement stmt = conexao.prepareStatement(sql);
				ResultSet resultado = stmt.executeQuery()) {

			while (resultado.next()) {

				Participacao participacao = new Participacao();

				participacao.setEstudanteId(resultado.getLong("estudante_id"));

				participacao.setAtividadeId(resultado.getLong("atividade_id"));

				participacao.setFuncao(resultado.getString("funcao"));

				participacao.setDescricaoContribuicao(resultado.getString("descricao_contribuicao"));

				participacao.setNomeEstudante(resultado.getString("nome_estudante"));

				participacao.setTituloAtividade(resultado.getString("titulo_atividade"));

				participacoes.add(participacao);
			}
		}

		return participacoes;
	}

	public void excluir(Long estudanteId, Long atividadeId) throws SQLException {

		String sql = "DELETE FROM participacao " + "WHERE estudante_id = ? AND atividade_id = ?";

		try (Connection conexao = Conexao.conectar(); PreparedStatement stmt = conexao.prepareStatement(sql)) {

			stmt.setLong(1, estudanteId);
			stmt.setLong(2, atividadeId);

			stmt.executeUpdate();
		}
	}

	public List<Participacao> listarPorAtividade(Long atividadeId) throws SQLException {

		List<Participacao> participacoes = new ArrayList<>();

		String sql = "SELECT p.estudante_id, p.atividade_id, " + "p.funcao, p.descricao_contribuicao, "
				+ "e.nome AS nome_estudante, " + "a.titulo AS titulo_atividade " + "FROM participacao p "
				+ "INNER JOIN estudante e ON p.estudante_id = e.id "
				+ "INNER JOIN atividade a ON p.atividade_id = a.id " + "WHERE p.atividade_id = ? " + "ORDER BY e.nome";

		try (Connection conexao = Conexao.conectar(); PreparedStatement stmt = conexao.prepareStatement(sql)) {

			stmt.setLong(1, atividadeId);

			try (ResultSet resultado = stmt.executeQuery()) {

				while (resultado.next()) {

					Participacao participacao = new Participacao();

					participacao.setEstudanteId(resultado.getLong("estudante_id"));

					participacao.setAtividadeId(resultado.getLong("atividade_id"));

					participacao.setFuncao(resultado.getString("funcao"));

					participacao.setDescricaoContribuicao(resultado.getString("descricao_contribuicao"));

					participacao.setNomeEstudante(resultado.getString("nome_estudante"));

					participacao.setTituloAtividade(resultado.getString("titulo_atividade"));

					participacoes.add(participacao);
				}
			}
		}

		return participacoes;
	}

	public List<Participacao> listarPorEstudante(Long estudanteId) throws SQLException {
		List<Participacao> participacoes=new ArrayList<>();
		String sql="SELECT p.estudante_id,p.atividade_id,p.funcao,p.descricao_contribuicao,"+
				"a.titulo AS titulo_atividade,a.situacao,"+
				"COALESCE(string_agg(pl.ano || '/' || pl.semestre, ', ' ORDER BY pl.ano,pl.semestre),'') AS periodos "+
				"FROM participacao p INNER JOIN atividade a ON a.id=p.atividade_id "+
				"LEFT JOIN atividade_periodo ap ON ap.atividade_id=a.id "+
				"LEFT JOIN periodo_letivo pl ON pl.id=ap.periodo_id "+
				"WHERE p.estudante_id=? "+
				"GROUP BY p.estudante_id,p.atividade_id,p.funcao,p.descricao_contribuicao,a.titulo,a.situacao "+
				"ORDER BY a.titulo";
		try(Connection c=Conexao.conectar();PreparedStatement ps=c.prepareStatement(sql)){
			ps.setLong(1,estudanteId);
			try(ResultSet rs=ps.executeQuery()){
				while(rs.next()){
					Participacao q=new Participacao();
					q.setEstudanteId(rs.getLong("estudante_id"));
					q.setAtividadeId(rs.getLong("atividade_id"));
					q.setFuncao(rs.getString("funcao"));
					q.setDescricaoContribuicao(rs.getString("descricao_contribuicao"));
					q.setTituloAtividade(rs.getString("titulo_atividade"));
					q.setSituacaoAtividade(rs.getString("situacao"));
					q.setPeriodosAtividade(rs.getString("periodos"));
					participacoes.add(q);
				}
			}
		}
		return participacoes;
	}

	public boolean existe(Long estudanteId, Long atividadeId) throws SQLException {

		String sql = "SELECT COUNT(*) " + "FROM participacao " + "WHERE estudante_id = ? " + "AND atividade_id = ?";

		try (Connection conexao = Conexao.conectar(); PreparedStatement stmt = conexao.prepareStatement(sql)) {

			stmt.setLong(1, estudanteId);
			stmt.setLong(2, atividadeId);

			try (ResultSet resultado = stmt.executeQuery()) {

				if (resultado.next()) {
					return resultado.getInt(1) > 0;
				}
			}
		}

		return false;
	}

	public void atualizar(Participacao participacao) throws SQLException {
		String sql="UPDATE participacao SET funcao=?,descricao_contribuicao=? WHERE estudante_id=? AND atividade_id=?";
		try(Connection c=Conexao.conectar();PreparedStatement ps=c.prepareStatement(sql)){ps.setString(1,participacao.getFuncao());ps.setString(2,participacao.getDescricaoContribuicao());ps.setLong(3,participacao.getEstudanteId());ps.setLong(4,participacao.getAtividadeId());if(ps.executeUpdate()!=1)throw new SQLException("Participação não encontrada.");}
	}
}
